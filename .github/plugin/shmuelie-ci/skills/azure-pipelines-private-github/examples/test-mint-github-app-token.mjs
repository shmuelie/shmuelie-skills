import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import {
  assertSafeVariableName,
  assertSingleLineToken,
  createAppJwt,
  exchangeInstallationToken,
  formatAdoSecretVariable,
} from './mint-github-app-token.mjs';

const { privateKey, publicKey } = crypto.generateKeyPairSync('rsa', {
  modulusLength: 2048,
  privateKeyEncoding: { type: 'pkcs1', format: 'pem' },
  publicKeyEncoding: { type: 'spki', format: 'pem' },
});

let passed = 0;

async function runCase(name, fn) {
  await fn();
  passed += 1;
}

await runCase('createAppJwt builds and signs a verifiable RS256 JWT', () => {
  const now = 1735689600;
  const jwt = createAppJwt({
    appId: '123456',
    privateKeyPem: privateKey,
    nowSeconds: now,
    ttlSeconds: 540,
  });

  const parts = jwt.split('.');
  assert.equal(parts.length, 3);

  const header = JSON.parse(Buffer.from(parts[0], 'base64url').toString('utf8'));
  const payload = JSON.parse(Buffer.from(parts[1], 'base64url').toString('utf8'));
  assert.deepEqual(header, { alg: 'RS256', typ: 'JWT' });
  assert.deepEqual(payload, { iat: now - 60, exp: now + 540, iss: '123456' });

  const verifier = crypto.createVerify('RSA-SHA256');
  verifier.update(`${parts[0]}.${parts[1]}`);
  verifier.end();
  assert.equal(verifier.verify(publicKey, Buffer.from(parts[2], 'base64url')), true);
});

await runCase('createAppJwt rejects TTL above 600 seconds and invalid App IDs', () => {
  assert.throws(
    () => createAppJwt({ appId: '123', privateKeyPem: privateKey, ttlSeconds: 601 }),
    /ttlSeconds/
  );
  assert.throws(
    () => createAppJwt({ appId: '0', privateKeyPem: privateKey }),
    /Invalid GitHub App ID/
  );
});

await runCase('exchangeInstallationToken sends scoped POST without network', async () => {
  const calls = [];
  const fakeFetch = async (url, init) => {
    calls.push({ url, init });
    return {
      ok: true,
      status: 201,
      async json() {
        return { token: 'ghs_exampleInstallationToken123' };
      },
    };
  };

  const token = await exchangeInstallationToken({
    jwt: 'header.payload.sig',
    installationId: '987654',
    repositories: ['private-app'],
    fetchImpl: fakeFetch,
  });

  assert.equal(token, 'ghs_exampleInstallationToken123');
  assert.equal(calls.length, 1);
  assert.equal(calls[0].url, 'https://api.github.com/app/installations/987654/access_tokens');
  assert.equal(calls[0].init.method, 'POST');
  assert.equal(calls[0].init.headers.Authorization, 'Bearer header.payload.sig');
  assert.equal(calls[0].init.headers['Content-Type'], 'application/json');
  assert.deepEqual(JSON.parse(calls[0].init.body), { repositories: ['private-app'] });
});

await runCase('exchangeInstallationToken rejects HTTP errors and multiline tokens', async () => {
  await assert.rejects(
    () =>
      exchangeInstallationToken({
        jwt: 'a.b.c',
        installationId: '987654',
        fetchImpl: async () => ({
          ok: false,
          status: 403,
          async text() {
            return 'forbidden';
          },
        }),
      }),
    /HTTP 403: forbidden/
  );

  await assert.rejects(
    () =>
      exchangeInstallationToken({
        jwt: 'a.b.c',
        installationId: '987654',
        fetchImpl: async () => ({
          ok: true,
          status: 201,
          async json() {
            return { token: 'ghs_valid\n##vso[task.setvariable variable=EVIL]1' };
          },
        }),
      }),
    /single line/
  );
});

await runCase('formatAdoSecretVariable emits masked ADO logging command', () => {
  const line = formatAdoSecretVariable('GH_RELEASE_TOKEN', 'ghs_tokenValue42');
  assert.equal(line, '##vso[task.setvariable variable=GH_RELEASE_TOKEN;issecret=true]ghs_tokenValue42');
});

await runCase('assertSafeVariableName rejects command-injection names', () => {
  assert.equal(assertSafeVariableName('GH_TOKEN_1'), 'GH_TOKEN_1');
  for (const badName of ['', '1TOKEN', 'GH;isoutput=true', 'GH]TOKEN', 'GH\nTOKEN']) {
    assert.throws(() => assertSafeVariableName(badName), /Invalid Azure Pipelines variable name/);
  }
});

await runCase('assertSingleLineToken rejects empty and control-character tokens', () => {
  for (const badToken of ['', 'line1\nline2', 'line1\rline2', 'null\u0000byte']) {
    assert.throws(() => assertSingleLineToken(badToken));
  }
});

console.log(`Passed ${passed} offline GitHub App token helper cases.`);
