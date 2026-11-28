# MoriaLTD-Skills

Qui è dove vengono salvate tutte le info riguardo le skill che si vogliono aggiungere.

## Skill installate

| Fonte | Comando |
|---|---|
| emilkowalski/skills | `npx skills@latest add emilkowalski/skills` |
| pbakaus/impeccable | `npx skills add pbakaus/impeccable` |
| Leonxlnx/taste-skill (design-taste-frontend) | `npx skills add https://github.com/Leonxlnx/taste-skill --skill "design-taste-frontend"` |

## Integrazioni

| Nome | Comando |
|---|---|
| Context7 (MCP + OAuth, regola, skill) | `npx ctx7@latest setup --claude --mcp --oauth --yes` |

## Reinstallazione

`bash install.sh` esegue tutti i comandi sopra. Va rieseguito in ogni nuovo container; il login OAuth di Context7 resta da completare a mano.

## Log

- 2026-11-28: aggiunte le tre fonti di skill e Context7.

## Copia delle skill

La cartella `skills-backup/` contiene una copia di tutte le skill installate al 2026-11-28 (22 skill: emilkowalski/skills, impeccable, design-taste-frontend). È solo un archivio di traccia: l'installazione vera avviene con `install.sh`.
