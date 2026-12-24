# modules/ — reusable genre modules

**Status at v0.0.1: empty.** Planned list — only build a module when a second game needs it (rule of two).

| Module | What it provides | First needed by |
|---|---|---|
| `waves` | timed enemy spawn waves, difficulty ramp | — |
| `combat` | hitscan/projectile fire, HP, hit flash, knockback, death/respawn | — |
| `score` | run score, best score, end-of-run summary | — |
| `collect` | pickups, delivery, completion condition | — |
| `inventory` | item carriers + equip/use rules | — |
| `extraction` | stay-or-leave decision, extract zones, run end | — |
| `loot` | random rolled items, rarity/tier tables | — |
| `interact` | prompts, doors, chests, switches | — |
| `turns` | turn order, action points, end-turn | — |

Each module is a data-driven bundle (verbs/components + pack schema fragment + optional small code)
that a game enables in its pack. If a module is not listed here, it does not exist yet — write the gap
in the brief, do not fork the runtime.
