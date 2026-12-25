# Kapitel 16 – Fehlerbehebung

## Sind die Symbole quadratisch?

Nerd Font ist nicht installiert oder das Terminal verwendet es nicht.
`brew install --cask font-jetbrains-mono-nerd-font` und ändern Sie die Terminalschriftart.

## Farsi wird separat/gebrochen wiedergegeben?

Das Problem ist das Terminal, nicht nvim. Verwenden Sie kitty oder WezTerm oder iTerm2 (Kapitel 13).

## LSP funktioniert nach der Erstinstallation nicht?

```vim
:Mason          " vtsls و angularls نصب‌اند؟ اگر نه: MasonInstall vtsls angularls
:checkhealth
:LspInfo        " آیا سرور به فایل attach شده؟
```

Der erste Durchlauf wird eine Weile dauern (Mason lädt gerade herunter). Warten Sie und öffnen Sie nvim erneut.

## Die automatische Vervollständigung kam nicht?

`:Lazy` – Siehe blink.cmp-Status (muss installiert sein). `:checkhealth blink` Es gibt auch

## „Smart Money“ hat den Konflikt nicht gezeigt?

Stellen Sie sicher, dass Sie sich im Git-Root befinden (`:pwd`). In der Benachrichtigung wird ein Netzwerk-/Zugriffsfehler angezeigt. Wenn die Rebase unvollständig bleibt: `:Gabort` Rücksendungen sind sicher.

## Lazygit lässt sich nicht öffnen?

Starten Sie `movim` und prüfen Sie `:echo exepath('lazygit')`. Ist der Pfad leer, führen Sie das Installationsprogramm erneut aus. Für `Space gg` benötigen Sie auch Git.

## Faltung funktioniert nicht / alles klappt?

`zR` alle öffnen; `zM` Alle schließen Wenn UFO nicht geladen werden kann: `:Lazy` → nvim-ufo → Status.

## Terminal Punch (Strg+Klick und Alt+Klick) funktioniert nicht?

Einige Terminals schlucken diese Ereignisse selbst:
- **kitty**: Standard ist OK. Wenn Strg+Klick die URL öffnen soll, `mouse_map left press ...` Überprüfen Sie die
- **iTerm2**: Ausgezeichnet (Standard). Strg+Klick = Verlinkung möglich; Binden Sie es nicht in Einstellungen → Zeiger.
- **WezTerm**: `mouse_bindings` Überprüfen Sie die

## Debug wurde nicht gestartet?

`:Mason` → `js-debug-adapter` Zum Anhängen: Server mit installiert werden `--inspect`/`--inspect-brk` ist aktiv (Port 9229).

## Ist LocalHistory leer?

Schnappschüsse nach jedem `:w` sind vergeben Neue Datei? Zuerst speichern. Route: `:lua print(vim.fn.stdpath('state'))` → Ordner `local-history`.

## Das Theme konnte nicht gespeichert werden?

`<leader>ut` → Geben Sie das Thema ein → Datei `~/.local/state/nvim/colorscheme.txt` Der Theme-Name sollte lauten:
`:lua print(io.open(vim.fn.stdpath('state')..'/colorscheme.txt'):read('a'))`

## Vollständiger Reset

```bash
mv ~/.config/nvim ~/.config/nvim.broken
git clone https://github.com/moeinparvizi/movim.git ~/.config/nvim
rm -rf ~/.local/share/nvim ~/.local/state/nvim   # پاک کردن پلاگین‌ها (اختیاری، سنگین است)
nvim
```

## Fehler „Abfragefehler ... Ungültiger Knotentyp“ beim Öffnen der Datei?

Der Fehlertext sieht normalerweise so aus: `Invalid node type "static_member_expression"` (oder ein anderer Knoten).

**Grund:** Die kompilierten Parser von Treesitter verbleiben auf der Festplatte einer älteren Konfiguration und sind nicht mit Plugin-Abfragedateien kompatibel (normalerweise in `~/.local/share/nvim/site/parser/`).

**Lösung:**

```bash
# پارسرهای قدیمی را کنار بگذارید
mv ~/.local/share/nvim/site/parser ~/.local/share/nvim/site/parser.old-$(date +%Y%m%d)

# پارسرها را از نو با نسخهٔ درست کامپایل کنید
nvim --headless "+TSInstallSync! angular python javascript tsx typescript" +qa
nvim   # بعد باز کردن فایل، دیگر خطا نمی‌بینید
```

Eine schnelle Überprüfung, ob alle Abfragen fehlerfrei sind `fails=0` drucken):

```bash
nvim --headless "+lua vim.defer_fn(function() local f=0 for _,l in ipairs({'javascript','typescript','tsx','angular','python','lua'}) do if not pcall(vim.treesitter.query.get,l,'highlights') then f=f+1 print('FAIL '..l) end end print('fails='..f) vim.cmd('qa') end, 4000)"
```

## Diagnosetools

```vim
:checkhealth         " سلامت کل سیستم
:Lazy                " وضعیت پلاگین‌ها (خطاها قرمز)
:Mason               " نصب/وضعیت ابزارها
:messages            " لاگ پیام‌ها
:LspInfo             " سرورهای فایل جاری
:ConformInfo         " وضعیت فرمتر
:Notifications       " تاریخچه نوتیفیکیشن‌ها
```

Zurück zu [Liste](README.md)
