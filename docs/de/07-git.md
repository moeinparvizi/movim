# Kapitel 7 – Git

Änderungen prüfen, Konflikte lösen und Branches verwalten, ohne den Editor zu verlassen.

## Übersichtskarte

Projektauswahl, Pull-Methode, Remote und Branch erfolgen im durchsuchbaren Popup in der Mitte des Bildschirms. Geben Sie ein, um zu filtern, scrollen Sie mit den Auf- und Ab-Tasten und `Enter` Oder doppelklicken Sie zur Auswahl. `Esc` Bricht den Auswahlvorgang ab. Der Projektname wird zusammen mit dem Pfad angezeigt, um Projekte mit demselben Namen zu identifizieren.

Wenn der Arbeitsbereich mehrere Repositorys enthält, öffnen Sie Git mit `Space gg` (lazygit)، `Space gd` (Diffview)، `Space ge` (Statusbaum) und `Space gu/gL/gb` (Git Finder) fragt zunächst, welches Projekt Sie möchten. Durch die Auswahl eines Repositorys wird der Arbeitsbereichspfad nicht geändert. Durch das Abwählen wird nichts geöffnet. Wird nur ein Container gefunden, wird dieser direkt geöffnet. `Space gc` Es ist immer noch ein Commit-Protokoll.

Das übergeordnete Repository, das aktuelle Datei-Repository und die Unterordner-Repositorys werden bis zu einer Tiefe von drei identifiziert. Abhängigkeits- und Ausgabeordner wie `node_modules`، `vendor`، `dist` und `build` werden nicht gescannt; Der Scan umfasst maximal 3000 Ordner. Öffnen Sie für ein detaillierteres Projekt denselben Ordner wie den Arbeitsbereich.

Die Repository-Validierung erfolgt im Hintergrund, sodass Sie mit dem Editor arbeiten können, während Git antwortet. Ein Git-Fehler wird angezeigt; Wenn Sie während der Prüfung den Arbeitsbereich wechseln, wird das Ergebnis der vorherigen Auswahl nicht geöffnet.

| WebStorm-Arbeit | hier | Erklärung |
|---|---|---|
| **Ctrl+T** (Update Project) | `<leader>gp` | **kluges Geld** - Runter |
| Resolve Conflicts | Automatisch mit Diffview + `co/ct/cb` | unten |
| Ctrl+K Commit | `<leader>gc` / `<leader>gC` | |
| Ctrl+Shift+K Push | `<leader>gP` | |
| Shelve / Unshelve | `<leader>gS` / `<leader>gs` | stash |
| Git tool window | `<leader>gg` (Lazygit) oder `<leader>gd` (Diffview) | |
| Annotate/Blame | `<leader>gb` | |
| Show Diff | `<leader>gd` → Datei auswählen | |
| Unversioned Files | `<leader>gu` oder `<leader>ge` | |
| Local History | `<leader>hl` (Kapitel 8) | |

## Smart Money – Das Gleiche wie Strg+T

mit `Space gp` oder `:Gpull` Option **Pull all workspace repositories** Wählen Sie diese Option aus, um alle Unterordner des Arbeitsbereichs zu durchsuchen und abzurufen, einschließlich verschachtelter Repositorys bzw. Arbeitsbäume. Ordnerverknüpfungen werden nicht befolgt; Wenn sich der Arbeitsbereich innerhalb eines Repositorys befindet, wird auch das übergeordnete Repository überprüft. Jedes Repository verwendet den Upstream seines aktuellen Zweigs. In diesem Modus werden lokale Änderungen nicht automatisch gespeichert. Für dasselbe Repository werden nicht gespeicherte Datei im Editor, halbfertiger Vorgang, kein Upstream, Authentifizierungsfehler oder blockierende Gebietsschemaänderungen gemeldet. Bei Konflikten wird ein Menü zum Öffnen von Diffview und Stoppen, Fortfahren mit anderen Repositorys oder Stoppen angezeigt. Es wird keine Seite automatisch ausgewählt; In Diffview mit `Space cm` Wählen Sie die gewünschte Seite, speichern und stellen Sie die Datei bereit und `:Gcontinue` hit Am Ende wird das Ergebnis jedes Fehlers und die Anzahl der erfolgreichen Fehler angezeigt. Wenn Sie den Arbeitsbereich ändern, wird der Rest des Vorgangs abgebrochen. Für privates Remoting muss zuvor die Git-Authentifizierung eingerichtet werden.

Option **Pull a selected remote branch** Das vorherige Verhalten führt die Zweigauswahl aus:

wann `<leader>gp` oder `:Gpull` Wählen Sie zunächst den Remote-Zweig aus (er wird automatisch ausgewählt, wenn nur einer vorhanden ist) und wählen Sie dann den Quellzweig aus der aktualisierten Serverliste aus. Am aktuellen Brunch ändert sich nichts. Nach der Auswahl Git mit `pull --no-rebase --autostash` Führt die Quelländerungen im aktuellen Zweig zusammen und versucht, die nachverfolgten lokalen Änderungen rückgängig zu machen. Speichern Sie die nicht gespeicherten Dateien zunächst selbst im Editor. Das Tool speichert sie nicht automatisch. Nicht verfolgte Dateien werden nicht im Autostash abgelegt und Git stoppt den Vorgang möglicherweise, wenn sie die empfangene Datei beeinträchtigen.

Für die Liste der Zweige und Pulls ist ein Fernzugriff erforderlich. Richten Sie für privates Remoting zuvor die Git-Authentifizierung ein. Durch Abwählen wird der Pull nicht durchgeführt. Im Konfliktfall wird Diffview geöffnet.

## Konfliktlösung (genau das Gleiche wie Strg+T Webstorm)

Diffview wird geöffnet, wenn ein Konflikt auftritt:

1. Wählen Sie im Dateibereich die in Konflikt stehende Datei aus und `Enter` offen
2. Im normalen Marj ist die linke Seite der aktuellen Zweigversion (**ours**), in der Mitte des bearbeitbaren Ergebnisses und auf der rechten Seite der empfangenen Zweigversion (**theirs**).
3. Bewegen Sie den Cursor über den Abschnitt mit dem Konflikt im mittleren Fenster und wählen Sie eine der Optionen aus:

| der Schlüssel | Arbeit |
|---|---|
| `]x` / `[x` | Zum nächsten/vorherigen Konflikt springen |
| `Space cm` | Öffnen Sie das linke oder rechte Auswahlmenü |
| `Space co` | linke Auswahl (unsere) |
| `Space ct` | richtige Wahl (ihre) |
| `Space ca` | Halten Sie beide Seiten fest |
| `]x` / `[x` | Wechseln Sie zwischen Konfliktabschnitten |

4. Speichern Sie die Datei, nachdem Sie alle Teile jeder Datei gelöst haben. Im Diffview-Dateienbedienfeld darauf `-` Schlag auf die Bühne. Nachdem alle beteiligten Dateien bereitgestellt wurden, `:Gcontinue` Es vervollständigt das Marj. `:Gabort` Bricht die aktuelle Zusammenführung oder Neubasis ab.

Wenn beim Wiederherstellen von Autostash ein Konflikt auftritt, ist die Bedeutung der beiden Seiten unterschiedlich: Die linke Seite ist das Ergebnis der Zusammenführung und die rechte Seite sind die lokal gespeicherten Änderungen. In diesem Fall kann die Marj beendet werden und der Vorrat wird behalten; Nach dem Lösen und Bereitstellen der Dateien mit `git stash list` Überprüfen Sie es und löschen Sie es erst, wenn Sie sicher sind. Bei einem Rebase werden auch die Seiten im Vergleich zur normalen Reihenfolge verschoben; Die Movim-Meldung gibt die Art der Operation an.

## Begehen

| der Schlüssel | Arbeit |
|---|---|
| `<leader>gc` | Gestaffelte Änderungen übernehmen (Meldungsfenster wird geöffnet) |
| `<leader>gC` | Zuerst wird alles (auch nicht verfolgt) bereitgestellt und dann festgeschrieben |
| `<leader>ga` | stage Die gesamte aktuelle Datei |
| `<leader>ghs` | Stufe nur aktueller/ausgewählter Teil (Abschnitt ändern). |
| `<leader>ghu` | Machen Sie den letzten Schritt rückgängig |

## Vornehm

| der Schlüssel | Arbeit |
|---|---|
| `<leader>gP` | push (wenn es nicht upstream ist, wird es von selbst festgelegt) |

## Stash – WebStorm zurückstellen/aufheben

| der Schlüssel | Arbeit |
|---|---|
| `<leader>gS` | Stash (einschließlich nicht verfolgter Dateien, mit zeitgesteuerter Nachricht) |
| `<leader>gs` | Den letzten Stash zurückgeben und löschen |

## lazygit – Komplette Git-Benutzeroberfläche

`<leader>gg` → Lazygit-Floating-Terminal (Sie brauchen es wirklich für Verlauf, Cherry-Pick, interaktives Rebase usw.):

- `space` stage/unstage file oder hunk – **Hier werden auch nicht versionierte Dateien angezeigt**
- `c` begehen, `P` push، `p` pull
- `b` Brunch: `space` Schalter, `n` Neuer Brunch
- `enter` bei commit = diff, `s` squash، `r` reword
- `?` Hilfe, `q` Abreise

## Änderungen und Verlauf anzeigen

| der Schlüssel | Arbeit |
|---|---|
| `<leader>gd` | Diffview: Status des gesamten Projekts + Diff jeder Datei |
| `<leader>gf` | Aktueller Dateiverlauf (jeder Commit mit Diff) |
| `<leader>gF` | Geschichte des gesamten Repos |
| `<leader>gb` | Inline-Schuld |
| `<leader>ghb` | Vollständige Schuld der aktuellen Zeile (Popup) |
| `<leader>gu` | Liste der geänderten/nicht versionierten Dateien (Teleskop) |
| `<leader>ge` | Das Gleiche wie der schwebende Explorer |

## Gutter (Seite des Codes) – Wie der blau/grüne Balken von Webstorm

- `▎` Grün = zusätzliche Zeile, Orange = Änderung, `▁` Rot = löschen
- `]h` / `[h` = zwischen Dateiänderungen springen
- `<leader>ghp` = Inline-Vorschau der Änderung
- `<leader>ghr` = den gleichen Abschnitt zurückgeben (Hunk zurücksetzen)
- `ih` = Auswahl eines Stücks in Form eines Textobjekts (z. B `dih`)

## Empfohlener Tagesablauf

```
صبح:            <leader>gp        (پول هوشمند)
کار می‌کنی...    (gitsigns کنار کد زنده است)
بخشی آماده شد:  <leader>ghs       (stage hunk)
                <leader>gc        (کامیت)
قبل از پوش:     <leader>gp        (یبار دیگه پول، اگر کانفلیخت حلش کن)
                <leader>gP        (پوش)
```

Weiter: [Kapitel 8 – Geschichte](08-history.md)
