const fs = require('node:fs');
const path = require('node:path');
const { createHash } = require('node:crypto');
const { execFileSync } = require('node:child_process');

const version = '0.68.0';
const hashes = {
  darwin_x86_64: 'c1959acf74a07087eb5892a7064981a16b8438973723950a2936d6e76a3b1901',
  darwin_arm64: 'fe9fec74347dd42eb82d89c85ad0cfc8182b127d64ab1abc10168ae5c810862e',
  linux_x86_64: 'a6d8b2b1e193f5a51cd69d7f33009d38842e57740a38099deb0a2865cd7c58a4',
  linux_arm64: '13b33efd07da18bb72728c794aafbcd5a5f6dd21ad427a235e4edf161660ccce',
  windows_x86_64: 'b8268b59245b7c78267137000194ff23c9072c9d7797689b82f8c7f67e1687b8',
  windows_arm64: '842765e15b6fd4ac6460a689db2569bb3d051bdd59ce31742c8ff54e816804b0',
};
const [platform, output] = process.argv.slice(2);
if (!['windows', 'darwin', 'linux'].includes(platform) || !output) {
  throw new Error('Usage: node bundle-lazygit.cjs <platform> <output directory>');
}
const cache = path.resolve(__dirname, '../../.tools/lazygit-downloads');
fs.mkdirSync(cache, { recursive: true });
const windows = platform === 'windows';
const binary = windows ? 'lazygit.exe' : 'lazygit';
for (const arch of ['x86_64', 'arm64']) {
  const target = platform + '_' + arch;
  const name = 'lazygit_' + version + '_' + target + (windows ? '.zip' : '.tar.gz');
  const archive = path.join(cache, name);
  const valid = file => fs.existsSync(file) &&
    createHash('sha256').update(fs.readFileSync(file)).digest('hex') === hashes[target];
  if (!valid(archive)) {
    const temporary = archive + '.' + process.pid + '.tmp';
    try {
      execFileSync('curl', ['-fsSL', '--retry', '3', '--output', temporary,
        'https://github.com/jesseduffield/lazygit/releases/download/v' + version + '/' + name]);
      if (!valid(temporary)) throw new Error('SHA256 mismatch for ' + name);
      fs.renameSync(temporary, archive);
    } finally {
      fs.rmSync(temporary, { force: true });
    }
  }
  const directory = path.join(output, arch);
  fs.mkdirSync(directory, { recursive: true });
  if (platform === 'darwin') {
    // Older Movim updaters limit each ZIP entry to 16 MiB. Keep the official
    // compressed archive (binary and MIT license) intact for offline install.
    if (fs.statSync(archive).size > 16 * 1024 * 1024) throw Error('Archive exceeds updater entry limit');
    fs.copyFileSync(archive, path.join(directory, 'lazygit.tar.gz'));
    console.log('Verified ' + name);
    continue;
  }
  for (const file of [binary, 'LICENSE']) {
    const bytes = execFileSync('tar', ['-xOf', name, file], {
      cwd: cache, maxBuffer: 128 * 1024 * 1024,
    });
    if (!bytes.length) throw new Error('Empty ' + file + ' in ' + name);
    const destination = path.join(directory, file);
    fs.writeFileSync(destination, bytes);
    fs.chmodSync(destination, file === binary ? 0o755 : 0o644);
  }
  console.log('Verified ' + name);
}
