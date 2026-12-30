import base64
import json
import os
import socket
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import quote, urlencode, urlsplit
from urllib.request import Request, urlopen


ROOT_DIR = Path(__file__).resolve().parent.parent


class JiraBackendError(Exception):
    def __init__(self, message, status_code=502):
        super().__init__(message)
        self.status_code = status_code


def load_dotenv(path=ROOT_DIR / '.env', environ=None):
    target = os.environ if environ is None else environ
    try:
        lines = Path(path).read_text(encoding='utf-8-sig').splitlines()
    except FileNotFoundError:
        return

    for line in lines:
        stripped = line.strip()
        if not stripped or stripped.startswith('#'):
            continue
        key, separator, value = stripped.partition('=')
        if not separator:
            continue
        key = key.strip()
        value = value.strip()
        if value[:1] in ("'", '"') and value[-1:] == value[:1]:
            value = value[1:-1]
        else:
            value = value.split('#', 1)[0].strip()
        if key and key not in target:
            target[key] = value


def read_jira_config(environ=None):
    values = os.environ if environ is None else environ
    try:
        timeout_ms = int(values.get('JIRA_TIMEOUT_MS', '15000'))
    except ValueError as error:
        raise ValueError('JIRA_TIMEOUT_MS must be a positive integer.') from error
    if timeout_ms <= 0:
        raise ValueError('JIRA_TIMEOUT_MS must be a positive integer.')
    return {
        'base_url': values.get('JIRA_BASE_URL', '').strip().rstrip('/'),
        'email': values.get('JIRA_EMAIL', '').strip(),
        'api_token': values.get('JIRA_API_TOKEN', ''),
        'board_id': values.get('JIRA_BOARD_ID', '').strip(),
        'timeout': timeout_ms / 1000,
    }


def is_configured(config):
    return bool(config['base_url'] and config['email'] and config['api_token'] and config['board_id'])


def fetch_story_count(config, open_url=urlopen):
    if not is_configured(config):
        raise JiraBackendError('Jira URL, email, API token, and board ID must be configured in .env.', 503)
    if not config['board_id'].isdecimal():
        raise JiraBackendError('JIRA_BOARD_ID must be a numeric board ID.', 503)
    parts = urlsplit(config['base_url'])
    if parts.scheme not in ('https', 'http') or not parts.netloc:
        raise JiraBackendError('JIRA_BASE_URL must be a valid Jira site URL.', 503)

    endpoint = (
        f"{config['base_url']}/rest/agile/1.0/board/"
        f"{quote(config['board_id'], safe='')}/issue?"
        f"{urlencode({'jql': 'issuetype = Story', 'maxResults': 1, 'startAt': 0})}"
    )
    credentials = base64.b64encode(f"{config['email']}:{config['api_token']}".encode('utf-8')).decode('ascii')
    request = Request(endpoint, headers={
        'Accept': 'application/json',
        'Authorization': f'Basic {credentials}',
    })

    try:
        with open_url(request, timeout=config['timeout']) as response:
            payload = json.loads(response.read().decode('utf-8'))
    except HTTPError as error:
        if error.code in (401, 403):
            raise JiraBackendError('Jira rejected the configured credentials or board permissions.') from error
        if error.code == 404:
            raise JiraBackendError('Jira board was not found or is not accessible.') from error
        raise JiraBackendError(f'Jira returned HTTP {error.code}.') from error
    except (TimeoutError, socket.timeout) as error:
        raise JiraBackendError('Jira request timed out.', 504) from error
    except URLError as error:
        if isinstance(error.reason, (TimeoutError, socket.timeout)):
            raise JiraBackendError('Jira request timed out.', 504) from error
        raise JiraBackendError('Unable to reach Jira. Check the configured URL and network access.') from error
    except (UnicodeDecodeError, json.JSONDecodeError) as error:
        raise JiraBackendError('Jira returned an invalid response.') from error

    story_count = payload.get('total') if isinstance(payload, dict) else None
    if isinstance(story_count, bool) or not isinstance(story_count, int) or story_count < 0:
        raise JiraBackendError('Jira response is missing its Story count.')
    return {
        'configured': True,
        'connected': True,
        'storyCount': story_count,
        'checkedAt': datetime.now(timezone.utc).isoformat(),
    }


class JiraRequestHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        route = self.path.split('?', 1)[0]
        if route in ('/', '/health'):
            return self.send_json(200, {
                'status': 'ok',
                'jiraConfigured': is_configured(read_jira_config()),
            })
        if route != '/stories/count':
            return self.send_json(404, {'error': 'Not found.'})

        config = read_jira_config()
        if not is_configured(config):
            return self.send_json(200, {
                'configured': False,
                'connected': False,
                'message': 'Jira URL, email, API token, and board ID must be configured in .env.',
            })
        try:
            return self.send_json(200, fetch_story_count(config))
        except JiraBackendError as error:
            return self.send_json(error.status_code, {'error': str(error)})

    def send_json(self, status_code, body):
        content = json.dumps(body).encode('utf-8')
        self.send_response(status_code)
        self.send_header('Content-Type', 'application/json; charset=utf-8')
        self.send_header('Content-Length', str(len(content)))
        self.send_header('Cache-Control', 'no-store')
        self.end_headers()
        self.wfile.write(content)


def main():
    load_dotenv()
    read_jira_config()
    try:
        port = int(os.environ.get('JIRA_BACKEND_PORT', '8002'))
    except ValueError as error:
        raise ValueError('JIRA_BACKEND_PORT must be a valid port number.') from error
    if not 1 <= port <= 65535:
        raise ValueError('JIRA_BACKEND_PORT must be between 1 and 65535.')

    server = ThreadingHTTPServer(('127.0.0.1', port), JiraRequestHandler)
    print(f'Jira Python backend listening on http://127.0.0.1:{port}', flush=True)
    server.serve_forever()


if __name__ == '__main__':
    main()
