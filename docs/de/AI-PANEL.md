# Künstliche Intelligenz im Film: Pi

`Space a a` Öffnet und schließt das rechte Panel. Fieber **Pi** Setzt die letzte Konversation desselben Ordners fort; Für ältere Gespräche innerhalb des Pi-Befehls `/resume` Klicken Sie auf „Über den Chattext scrollen“, damit das Textfeld fixiert bleibt.

mit `Space a e` Schreiben Sie die Anfrage in die ausgewählte Zeile oder den ausgewählten Text. Antwort in Tab **Inline** öffnet sich Um eine Bearbeitung vorzuschlagen, `y` Übernehmen Sie die Änderung und `n` lehnt es ab; Das Panel bleibt geöffnet. von **Model** oder `:AIModel` Wählen Sie das Bearbeitungsmodell aus. **History** oder `:AIHistory` Anfragen und Ergebnisse aus demselben Ordner `~/.movim/ai` Stellt wieder her. Vorschläge aus früheren Sitzungen dienen nur der Überprüfung.

Die Plugins pi-starline und pi-open-tui sind im Installationsprogramm enthalten. Im Pi mit `/starline` Statusleiste und mit `/open-tui` Passen Sie das Erscheinungsbild des Panels an.

mit `Space a a` Das grüne Pi-Panel wird rechts geöffnet. `:AILogin` Wählen Sie zwischen ChatGPT, Anthropic, OpenRouter, OpenCode oder einer benutzerdefinierten Verbindung. mit `:AIConfigure` Sie können eine benutzerdefinierte Adresse und ein benutzerdefiniertes Modell festlegen. Um das Standardmodell zu registrieren, in `/model` Drücken Sie Strg+S.

- mit `Space a e` Unterstreichen oder wählen Sie aus, welche Änderung erforderlich ist. Enter zeigt den Vorschlag im rechten Bereich an. `y` wendet die Änderung an; `n` lehnt es ab. Die Datei wird erst geändert, wenn Sie sie genehmigen.
- mit `Space a f` Die aktuelle Zeile oder der ausgewählte Text wird dem Pi-Nachrichtenentwurf hinzugefügt. Sie können es vor dem Senden bearbeiten.
- Interactive Chat verfügt über eigene Pi-Tools. Die Zeilenänderungsanforderung sendet nur den ausgewählten Text und Ihren Befehl und greift nicht auf Datei- oder Shell-Tools zu.

Pi wird unter der MIT-Lizenz vertrieben; Lizenztext in `ai/lua/movim_ai/PI-LICENSE.txt` ist
