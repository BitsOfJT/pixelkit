# pixelkit

Private kit for building **hi-bit 2.5D pixel games** quickly: one art pipeline, shared style packs, data-driven game packs, and two parity-tested runtimes (web/TypeScript + Godot).

> **Agent reading this first: stop before you write code or art.**
> Open `skills/new-game/SKILL.md`, run the onboarding interview with the user, write `game-brief.md`, and get explicit sign-off. Then follow `skills/build-playbook/SKILL.md`. Nothing is scaffolded, generated or coded before the brief is approved.

---

## Status — v0.0.1 (docs + skills seed)

| Part | State |
|---|---|
| README, style guide, build playbook | present |
| Agent skills (`skills/`) | present |
| `spec/` pack schema + conformance packs | not built |
| `web/` TypeScript + ply2d runtime (reference) | not extracted yet — reference code lives in the private `voidfall-online` repo (`web-proof/`) |
| `godot/` Godot runtime (parity) | not extracted yet — reference in `voidfall-online` (`game/`) |
| `pipeline/` art scripts | not extracted yet (`voidfall-online` has the working pieces and plans) |
| `modules/`, `style-packs/`, `examples/`, `scripts/` | skeleton only |

### What's proven vs what's a bet

**Proven (in `voidfall-online`):**
- ply2d renders a real 128-layer sprite stack in the browser at 60 fps (typecheck, build, 30 tests, screenshots).
- A Godot 4.8 slice runs and tests headlessly (430 checks).
- 4-view visual-hull carving works for machine/prop-class assets. Organic character carving was tried six times (V1–V6) and rejected — do not repeat it.

**Bets (not demonstrated yet):**
- "Any genre" from one data pack format — no second genre has been built.
- Two runtimes staying in sync via one conformance suite.
- The kit surviving a commercial-scale game (graduation path: pack → module → bespoke code).
- The hi-bit look being produced end-to-end by our own image-to-asset pipeline — no art has been generated through it yet.

**Rule:** never present a "bet" as if it already exists.

## Repo map

| Path | What goes here |
|---|---|
| `spec/` | pack format (entities, verbs, stats, items, rooms, loop, style ref) + conformance test packs |
| `web/` | TypeScript + ply2d runtime — the reference implementation |
| `godot/` | Godot 4 runtime — must pass the same conformance packs |
| `pipeline/` | art scripts: key → convert → palette → carve → review sheet; prompt templates |
| `modules/` | reusable genre modules: `waves`, `loot`, `extraction`, `inventory`, `turns`, … |
| `style-packs/` | projection + palette + lighting + technique matrix per look |
| `examples/` | tiny non-Voidfall games proving "any genre" + living conformance fixtures |
| `scripts/` | `create-game`, release/tag helpers |
| `docs/` | `BUILD-PLAYBOOK.md`, `STYLE-GUIDE.md` |
| `skills/` | agent skills: `new-game`, `build-playbook`, `art-pipeline`, `ship-check` |

## The three rules

1. **Interview before building.** Every game starts from the `new-game` interview and a signed-off `game-brief.md`.
2. **One benchmark scene first.** Pick the single scene/frame that must look and feel great. Nothing gets made that is not in it.
3. **Rule of two + gates.** Only add something to the kit when a second game needs it. Every stage has a gate; nothing moves forward until the Director (the user) says so.

## How a game consumes the kit

The kit is a private repo intended to be pulled into each game and pinned to a release tag.

- **Git submodule (both runtimes):**
  - Web game: `git submodule add git@github.com:BitsOfJT/pixelkit.git kit` → pin to a tag → import from `kit/web/`.
  - Godot game: submodule at `addons/pixelkit/` → Godot sees `res://addons/pixelkit/`.
  - Update deliberately: `git submodule update --remote`, bump the tag, rerun the conformance packs.
- **Scaffold:** `scripts/create-game` (planned) runs the interview, creates the game folder, adds the kit submodule pinned to the latest tag, writes the pack skeleton, copies `skills/` in, and prepares the first empty room.
- **Private access:** the repo and submodules need GitHub credentials (gh CLI or SSH keys). No secrets belong in any game repo.

## Skills

All four skills live in `skills/<name>/SKILL.md` with `references/` and `assets/` beside them.

- `new-game` — onboarding interview → `game-brief.md` + sign-off.
- `build-playbook` — the stage-by-stage pipeline (art, build, review) with gates.
- `art-pipeline` — image-model rules, prompt templates, conversion, 4-view gate, stack carving.
- `ship-check` — evidence and honest reporting before anything is called done.

Install/use:
- Per project: copy or symlink `skills/` into the game repo's `.agents/skills/` (OpenCode, Codex, Cursor read this; Claude Code uses `.claude/skills/`).
- User-level: copy into `~/.agents/skills/` or `~/.claude/skills/`.
- **This machine:** `./scripts/install-skills.sh` — copies `skills/` to `~/.agents/skills/` and the OpenCode slash-command wrappers to `~/.config/opencode/command/`; pass a project dir to also install into `<project>/.agents/skills/`.
- Via installer (once the repo is reachable with your Git credentials): `npx skills add BitsOfJT/pixelkit`, or clone it and run `npx skills add ./pixelkit`.

**OpenCode slash commands** (`commands/<name>.md`, installed by the script): `/new-game`, `/build-playbook`, `/art-pipeline`, `/ship-check`. Each one loads its skill. Note: skills are not slash commands by themselves — the command wrapper is what makes them show up in the `/` menu.

## Docs

- [`docs/BUILD-PLAYBOOK.md`](docs/BUILD-PLAYBOOK.md) — step-by-step instructions from idea to signed-off asset to playable scene.
- [`docs/STYLE-GUIDE.md`](docs/STYLE-GUIDE.md) — the vocabulary: hi-bit, sprite stack, voxel, HD-2D, 2.5D, projection, and how to choose per asset class.
- [`docs/TINY-GAMES.md`](docs/TINY-GAMES.md) — tiny games as the kit's proving ground: hard scope caps, the 3-gate tiny lane, the starter set (`hello-pack`, `arcade-1`, `cozy-1`) and graduation rules.
- [`docs/ANIMATION.md`](docs/ANIMATION.md) — the animation lane (Phase 2.5): motion by technique, keys-first frame animation with Gates A/B, frame budgets, and the scripts/assertions that lock palette, pivot and baseline.

## Licence

Private / internal, not for redistribution. Third-party credits in [`NOTICE`](NOTICE).
