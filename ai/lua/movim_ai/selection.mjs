import { readdirSync, readFileSync, unlinkSync } from 'node:fs';
import { join } from 'node:path';

export default function selection(pi) {
  let timer;
  pi.on('session_start', (_, ctx) => {
    clearInterval(timer);
    const dir = process.env.MOVIM_PI_INBOX;
    if (!dir || !ctx.hasUI) return;
    timer = setInterval(() => {
      try {
        for (const name of readdirSync(dir).filter(name => /^\d+\.json$/.test(name)).sort()) {
          const path = join(dir, name);
          ctx.ui.pasteToEditor(JSON.parse(readFileSync(path, 'utf8')));
          unlinkSync(path);
        }
      } catch { clearInterval(timer); ctx.ui.notify('Could not append Movim selection', 'error'); }
    }, 150);
    timer.unref();
  });
  pi.on('session_shutdown', () => clearInterval(timer));
}
