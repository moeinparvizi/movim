const pty = require('../../runtime/node_modules/node-pty');
const readline = require('node:readline');
const [cols, rows, ...args] = process.argv.slice(2);
const child = pty.spawn(process.execPath, args, { cols: +cols, rows: +rows, cwd: process.cwd(), env: process.env });
child.onData(data => process.stdout.write(JSON.stringify(data) + '\n'));
child.onExit(({ exitCode }) => { process.exitCode = exitCode; process.stdin.destroy(); });
const input = readline.createInterface({ input: process.stdin });
input.on('line', line => {
  const msg = JSON.parse(line);
  if (typeof msg === 'string') child.write(msg);
  else if (msg.cols && msg.rows) child.resize(msg.cols, msg.rows);
});
input.on('close', () => { try { child.kill(); } catch {} });
