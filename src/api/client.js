async function request(path, options = {}) {
  let response;
  try {
    response = await fetch(path, options);
  } catch (error) {
    if (error.name === 'AbortError') throw error;
    throw new Error('Cannot reach the S3OPS API server. Make sure it is running.');
  }
  if (!response.ok) {
    const body = await response.json().catch(() => null);
    throw new Error(body?.error || `Request failed with HTTP ${response.status}.`);
  }
  return response;
}

export async function getJson(path, { signal } = {}) {
  return (await request(path, { headers: { Accept: 'application/json' }, signal })).json();
}

export async function postJson(path, body, { signal } = {}) {
  const response = await request(path, {
    method: 'POST',
    headers: { Accept: 'application/json', 'Content-Type': 'application/json' },
    body: JSON.stringify(body),
    signal,
  });
  return response.json();
}

export async function uploadFile(path, file, { signal } = {}) {
  const response = await request(path, {
    method: 'POST',
    headers: { Accept: 'application/json', 'Content-Type': 'application/octet-stream', 'X-File-Name': encodeURIComponent(file.name) },
    body: file,
    signal,
  });
  return response.json();
}

export async function downloadFile(path, fallbackName) {
  const response = await request(path);
  const disposition = response.headers.get('Content-Disposition') || '';
  const name = disposition.match(/filename="?([^";]+)"?/)?.[1] || fallbackName;
  const url = URL.createObjectURL(await response.blob());
  const link = document.createElement('a');
  link.href = url;
  link.download = name;
  document.body.append(link);
  link.click();
  link.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
  return name;
}
