// Only invoked on explicit approval. Project scripts run with the user's permissions.
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const { spawnSync } = require('node:child_process');

function executable(name) {
  for (const dir of (process.env.PATH || '').split(path.delimiter)) {
    const file = path.join(dir, name);
    if (fs.existsSync(file)) return fs.realpathSync(file);
  }
}

function tools(root) {
  const pkg = path.join(root, 'package.json');
  const scripts = fs.existsSync(pkg) ? JSON.parse(fs.readFileSync(pkg, 'utf8')).scripts || {} : {};
  const checks = [];
  if (scripts.test) {
    const npm = executable(process.platform === 'win32' ? 'npm.cmd' : 'npm');
    const cli = npm && (process.platform === 'win32'
      ? path.join(path.dirname(npm), 'node_modules/npm/bin/npm-cli.js') : npm);
    if (!cli || !fs.existsSync(cli)) throw Error('npm CLI not found');
    checks.push(['npm test', [cli, 'test']]);
  } else {
    checks.push(['node --test', ['--test']]);
  }
  if (fs.existsSync(path.join(root, 'tsconfig.json'))) {
    const local = path.join(root, 'node_modules/typescript/bin/tsc');
    let tsc = fs.existsSync(local) ? 'node_modules/typescript/bin/tsc' : executable('tsc');
    if (tsc && process.platform === 'win32' && path.isAbsolute(tsc)) {
      const global = path.join(path.dirname(tsc), 'node_modules/typescript/bin/tsc');
      if (fs.existsSync(global)) tsc = global;
    }
    if (!tsc) throw Error('TypeScript compiler not found. Install typescript in this project.');
    checks.push(['tsc --noEmit', [tsc, '--noEmit', '--pretty', 'false']]);
  }
  return checks;
}

function copy(root, target) {
  let bytes = 0;
  fs.cpSync(root, target, { recursive: true, filter(file) {
    const name = path.basename(file);
    if (file !== root && /^(\.git|\.movim|\.ssh|\.env.*|credentials.*|secrets?|auth\.json|.*\.(pem|key))$/i.test(name)) return false;
    const stat = fs.lstatSync(file);
    if (stat.isSymbolicLink() || (!stat.isFile() && !stat.isDirectory())) return false;
    bytes += stat.size;
    if (bytes > 1024 ** 3) throw Error('Project exceeds the 1 GiB preview limit');
    return true;
  } });
}

function overlay(root, files) {
  for (const { path: name, text } of files) {
    const dest = path.resolve(root, name);
    if (!dest.startsWith(root + path.sep)) throw Error('Path outside temporary project');
    if (!fs.existsSync(dest) || !fs.statSync(dest).isFile()) throw Error('Missing file in copy: ' + name);
    fs.writeFileSync(dest, text);
  }
}

function run(root, checks) {
  return checks.map(([name, args]) => {
    const result = spawnSync(process.execPath, args, {
      cwd: root, encoding: 'utf8', timeout: 90000, maxBuffer: 4 * 1024 * 1024,
      env: { ...process.env, INIT_CWD: root, NO_COLOR: '1', CI: 'true' },
    });
    if (result.error || result.status === null) throw result.error || Error('Check terminated');
    const output = (result.stdout + '\n' + result.stderr).replaceAll(root, '.').replaceAll(root.replaceAll('\\', '/'), '.');
    const issues = output.split(/\r?\n/).filter(line => /error TS\d+|^not ok\b|\b(FAIL|Error:|failed)\b/i.test(line))
      .map(line => line.replace(/^not ok \d+ /, 'not ok '));
    return { name, status: result.status, issues, output: output.trim().slice(-12000) };
  });
}

function compare(before, after) {
  return after.map((result, index) => {
    const previous = before[index];
    const old = new Set(previous.issues), current = new Set(result.issues);
    const added = result.issues.filter(line => !old.has(line));
    const existing = result.issues.filter(line => old.has(line));
    const resolved = previous.issues.filter(line => !current.has(line));
    return { name: result.name, before: previous.status, after: result.status,
      added, existing, resolved, baseline: previous.output, proposed: result.output };
  });
}

function check(payload) {
  const root = fs.realpathSync(payload.root);
  const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'movim-preview-'));
  try {
    if (temp.startsWith(root + path.sep)) throw Error('Temporary directory inside project');
    const before = path.join(temp, 'before'), after = path.join(temp, 'after');
    copy(root, before);
    overlay(before, payload.baseline);
    fs.cpSync(before, after, { recursive: true });
    overlay(after, payload.proposed);
    const checks = tools(before);
    return compare(run(before, checks), run(after, checks));
  } finally {
    fs.rmSync(temp, { recursive: true, force: true, maxRetries: 3 });
  }
}

try {
  process.stdout.write(JSON.stringify(check(JSON.parse(fs.readFileSync(0, 'utf8')))));
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
