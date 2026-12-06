import { setTimeout as esperar } from 'node:timers/promises';
import assert from 'node:assert/strict';
const url = new URL(process.argv[2] || 'http://127.0.0.1:3001').origin;
for (let i=0; i<20; i++) {
  try {
    const r = await fetch(url, {signal: AbortSignal.timeout(5000)});
    assert.ok(r.ok && (await r.text()).includes('form-imc'));
    break;
  } catch (e) { if (i === 19) throw e; await esperar(250); }
}
for (const [peso, imc, situacao] of [[80,20,'Peso adequado'],[120,30,'Obesidade'],[100,25,'Sobrepeso'],[99.99,25,'Sobrepeso']]) {
  const r = await fetch(url+'/api/imc', {method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({peso,altura:2}),signal:AbortSignal.timeout(10000)});
  assert.equal(r.status,200);
  assert.deepEqual(await r.json(), {imc,situacao});
  console.log(peso, 'kg, 2 m →', imc.toFixed(2), situacao);
}
