import base64
import json
import sys
import tempfile
import unittest
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import parse_qs, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'server'))

from jira_backend import JiraBackendError, fetch_story_count, is_configured, load_dotenv, read_jira_config


class FakeResponse:
    def __init__(self, body):
        self.body = json.dumps(body).encode('utf-8')

    def __enter__(self):
        return self

    def __exit__(self, *args):
        return False

    def read(self):
        return self.body


class JiraBackendTests(unittest.TestCase):
    def setUp(self):
        self.config = {
            'base_url': 'https://example.atlassian.net',
            'email': 'user@example.com',
            'api_token': 'test-token',
            'board_id': '42',
            'timeout': 1,
        }

    def test_reads_credentials_from_dotenv_without_overwriting_environment(self):
        with tempfile.TemporaryDirectory() as directory:
            dotenv = Path(directory) / '.env'
            dotenv.write_text(
                "JIRA_BASE_URL=https://example.atlassian.net/\n"
                "JIRA_EMAIL=from-file@example.com\n"
                "JIRA_API_TOKEN='token with special chars&>'\n"
                "JIRA_BOARD_ID=42\n",
                encoding='utf-8',
            )
            values = {'JIRA_EMAIL': 'environment@example.com'}
            load_dotenv(dotenv, values)

        config = read_jira_config(values)
        self.assertEqual(config['base_url'], 'https://example.atlassian.net')
        self.assertEqual(config['email'], 'environment@example.com')
        self.assertEqual(config['api_token'], 'token with special chars&>')
        self.assertEqual(config['board_id'], '42')

    def test_fetches_count_for_only_story_issues_on_selected_board(self):
        captured = {}

        def open_url(request, timeout):
            captured['request'] = request
            captured['timeout'] = timeout
            return FakeResponse({'total': 9, 'issues': [{}]})

        result = fetch_story_count(self.config, open_url)
        request = captured['request']
        self.assertEqual(urlsplit(request.full_url).path, '/rest/agile/1.0/board/42/issue')
        self.assertEqual(parse_qs(urlsplit(request.full_url).query), {
            'jql': ['issuetype = Story'],
            'maxResults': ['1'],
            'startAt': ['0'],
        })
        expected_auth = base64.b64encode(b'user@example.com:test-token').decode('ascii')
        self.assertEqual(request.get_header('Authorization'), f'Basic {expected_auth}')
        self.assertEqual(captured['timeout'], 1)
        self.assertEqual(result['storyCount'], 9)

    def test_requires_full_credentials_and_numeric_board_id(self):
        with self.assertRaisesRegex(JiraBackendError, 'configured in .env'):
            fetch_story_count({**self.config, 'api_token': ''})
        with self.assertRaisesRegex(JiraBackendError, 'numeric board ID'):
            fetch_story_count({**self.config, 'board_id': 'not-a-number'})

    def test_maps_authentication_failures_to_safe_errors(self):
        def reject_request(request, timeout):
            raise HTTPError(request.full_url, 401, 'unauthorized', {}, None)

        with self.assertRaisesRegex(JiraBackendError, 'credentials or board permissions'):
            fetch_story_count(self.config, reject_request)

    def test_missing_jira_configuration_is_not_treated_as_connected(self):
        config = read_jira_config({})
        self.assertFalse(is_configured(config))


if __name__ == '__main__':
    unittest.main()
