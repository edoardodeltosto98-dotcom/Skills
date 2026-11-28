Skills

Qui è dove vengono salvate tutte le info riguardo le skill che si vogliono aggiungere.

## Skill installate

| Fonte | Comando | Skill incluse |
|---|---|---|
| emilkowalski/skills | `npx skills@latest add emilkowalski/skills` | animate, animate-expo, animation-performance, animation-vocabulary, apple-design, ask-emil, ask-sonner, break-ui, choreograph, emil-design-eng, find-animation-opportunities, gestures, improve-animations, learn-taste, mobile-native, pick-ui-library, prototype, remove-animations, review-animations, write-swift (20) |
| pbakaus/impeccable | `npx skills add pbakaus/impeccable` | impeccable (1) |
| Leonxlnx/taste-skill | `npx skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend"` | design-taste-frontend (1) |

## Integrazioni

| Nome | Comando |
|---|---|
| Context7 (MCP + OAuth, regola, skill) | `npx ctx7@latest setup --claude --mcp --oauth --yes` |

## Reinstallazione

`bash install.sh` esegue tutti i comandi sopra. Va rieseguito in ogni nuovo container; il login OAuth di Context7 resta da completare a mano.

Nelle sessioni cloud l'hook SessionStart (`.claude/hooks/session-start.sh`, registrato in `.claude/settings.json`) lo esegue in automatico e lo salta se `install.sh` non è cambiato. L'hook è asincrono: la sessione parte subito e le skill compaiono a installazione finita.

## Log

- 2026-11-28: aggiunte le tre fonti di skill e Context7.
- 2026-11-28: hook SessionStart reso asincrono; `skills-lock.json` resta nel repo.
- 2026-11-28: aggiunto l'hook SessionStart che reinstalla le skill nelle sessioni cloud; elencate nel README le 22 skill per fonte.

## Copia delle skill

La cartella `skills-backup/` contiene una copia di tutte le skill installate al 2026-11-28 (22 skill: emilkowalski/skills, impeccable, design-taste-frontend). È solo un archivio di traccia: l'installazione vera avviene con `install.sh`.
