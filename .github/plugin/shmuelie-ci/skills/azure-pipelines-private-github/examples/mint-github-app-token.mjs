import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const VARIABLE_NAME_PATTERN = /^[A-Za-z_][A-Za-z0-9_]*$/;
const MAX_JWT_TTL_SECONDS = 600;
const DEFAULT_JWT_TTL_SECONDS = 540;
const CLOCK_SKEW_BACKDATE_SECONDS = 60;

export function assertSafeVariableName(variableName) {
  if (typeof variableName !== 'string' || !VARIABLE_NAME_PATTERN.test(variableName)) {
    throw new Error(
      `Invalid Azure Pipelines variable name '${variableName}'. Expected ${VARIABLE_NAME_PATTERN}.`
    );
  }
  return variableName;
}

export function assertSingleLineToken(token) {
  if (typeof token !== 'string' || token.length === 0) {
    throw new Error('GitHub installation token must be a non-empty string.');
  }
  if (/[\r\n\u0000-\u001f\u007f]/.test(token)) {
    throw new Error('GitHub installation token must be a single line with no control characters.');
  }
  return token;
}

function toBase64Url(value) {
  const buffer = Buffer.isBuffer(value) ? value : Buffer.from(value, 'utf8');
  return buffer.toString('base64url');
}

export function createAppJwt({
  appId,
  privateKeyPem,
  nowSeconds = Math.floor(Date.now() / 1000),
  ttlSeconds = DEFAULT_JWT_TTL_SECONDS,
}) {
  const normalizedAppId = String(appId ?? '').trim();
  if (!/^[1-9][0-9]*$/.test(normalizedAppId)) {
    throw new Error(`Invalid GitHub App ID '${appId}'. Expected a positive integer.`);
  }
  if (typeof privateKeyPem !== 'string' || !privateKeyPem.includes('BEGIN')) {
    throw new Error('Private key PEM must be a non-empty PEM string.');
  }
  if (!Number.isInteger(ttlSeconds) || ttlSeconds <= 0 || ttlSeconds > MAX_JWT_TTL_SECONDS) {
    throw new Error(`JWT ttlSeconds must be an integer between 1 and ${MAX_JWT_TTL_SECONDS}.`);
  }

  const header = toBase64Url(JSON.stringify({ alg: 'RS256', typ: 'JWT' }));
  const payload = toBase64Url(
    JSON.stringify({
      iat: nowSeconds - CLOCK_SKEW_BACKDATE_SECONDS,
      exp: nowSeconds + ttlSeconds,
      iss: normalizedAppId,
    })
  );

  const signingInput = `${header}.${payload}`;
  const signer = crypto.createSign('RSA-SHA256');
  signer.update(signingInput);
  signer.end();
  const signature = toBase64Url(signer.sign(privateKeyPem));
  return `${signingInput}.${signature}`;
}

export async function exchangeInstallationToken({
  jwt,
  installationId,
  repositories = [],
  fetchImpl = globalThis.fetch,
  apiBaseUrl = 'https://api.github.com',
}) {
  const normalizedInstallationId = String(installationId ?? '').trim();
  if (!/^[1-9][0-9]*$/.test(normalizedInstallationId)) {
    throw new Error(
      `Invalid GitHub installation ID '${installationId}'. Expected a positive integer.`
    );
  }
  if (typeof fetchImpl !== 'function') {
    throw new Error('A fetch implementation is required.');
  }

  const base = apiBaseUrl.replace(/\/+$/, '');
  const url = `${base}/app/installations/${normalizedInstallationId}/access_tokens`;
  const repoList = Array.isArray(repositories)
    ? repositories.map((repo) => String(repo).trim()).filter(Boolean)
    : [];
  const init = {
    method: 'POST',
    headers: {
      Accept: 'application/vnd.github+json',
      Authorization: `Bearer ${jwt}`,
      'X-GitHub-Api-Version': '2022-11-28',
      'User-Agent': 'azure-pipelines-github-app-token',
    },
  };
  if (repoList.length > 0) {
    init.headers['Content-Type'] = 'application/json';
    init.body = JSON.stringify({ repositories: repoList });
  }

  const response = await fetchImpl(url, init);
  if (!response.ok) {
    const detail = typeof response.text === 'function' ? await response.text() : '';
    throw new Error(
      `GitHub access_tokens request failed with HTTP ${response.status}${detail ? `: ${detail}` : ''}`
    );
  }

  const body = await response.json();
  return assertSingleLineToken(body?.token);
}

export function formatAdoSecretVariable(variableName, token) {
  const safeName = assertSafeVariableName(variableName);
  const safeToken = assertSingleLineToken(token);
  return `##vso[task.setvariable variable=${safeName};issecret=true]${safeToken}`;
}

async function runCli() {
  const appId = process.env.GITHUB_APP_ID;
  const installationId = process.env.GITHUB_INSTALLATION_ID;
  const pemPath = process.env.GITHUB_APP_PRIVATE_KEY_PATH;
  const variableName = process.env.ADO_OUTPUT_VARIABLE || 'GITHUB_APP_TOKEN';
  const repositories = (process.env.GITHUB_REPOSITORIES || '')
    .split(',')
    .map((entry) => entry.trim())
    .filter(Boolean);

  if (!pemPath) {
    throw new Error('GITHUB_APP_PRIVATE_KEY_PATH is required.');
  }

  const privateKeyPem = fs.readFileSync(pemPath, 'utf8');
  const jwt = createAppJwt({ appId, privateKeyPem });
  const token = await exchangeInstallationToken({ jwt, installationId, repositories });
  process.stdout.write(`${formatAdoSecretVariable(variableName, token)}\n`);
}

const isDirectRun =
  process.argv[1] && path.resolve(process.argv[1]) === path.resolve(fileURLToPath(import.meta.url));

if (isDirectRun) {
  runCli().catch((error) => {
    process.stderr.write(`${error.message}\n`);
    process.exitCode = 1;
  });
}
