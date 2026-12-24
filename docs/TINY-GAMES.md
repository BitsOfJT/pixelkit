# Tiny games — the kit's proving ground

Tiny games are first-class in pixelkit, not examples that happen to be small.
Every kit feature, style pack and pipeline step must be proven in a tiny game
before it counts as kit. A tiny game is also the fastest way to start a real
game: it *is* the benchmark scene, playable.

## What counts as tiny

- One screen / one room. No scrolling world, no second level.
- One core verb (shoot, collect, deliver, dodge, extract — pick one).
- One session: under 5 minutes, with a clear end (score, win, death, delivery).
- Hard asset cap: 1 character, 2 props, 1 ground/tile set, 1 FX. That is the
  benchmark scene — nothing gets made that is not in it.
- One style pack, one runtime (web — the reference runtime).

If it needs more than that, it is not tiny. Cut it until it is.

## The tiny lane (fast gates)

Tiny games do not run the full 9-gate playbook. Three gates only:

1. **Brief** — short-form brief (5 questions, not 10: verb, feeling, look /
   style pack, end condition, benchmark frame). Director says yes.
2. **Playable** — the game runs end-to-end with placeholder or converted art,
   tests pass, one screenshot at 1:1 and 3x. Director plays it.
3. **Fun / look verdict** — Director approves, asks for one fix, or rejects.
   Only an approved tiny game graduates its systems into modules or the spec.

All automated gates (conversion assertions, palette, dimensions) still run —
they just do not need a Director tap each. Director taps are for look and feel
only.

## The starter set

| Tiny game | Verb / loop | What it proves |
|---|---|---|
| `hello-pack` | move + interact, one room | pack format v0, loaders, camera, input, save — the smoke test |
| `arcade-1` | shoot waves, score, die | `waves`, `combat`, `score` modules; stack props under fire |
| `cozy-1` | explore, collect, deliver — deliberately no combat | the kit is not a shooter kit: `collect`, `interact`, `inventory` |

Build them in that order. Do not build a fourth tiny game until one of these
has graduated a module a second game actually used (rule of two).

## Graduation

- A tiny game that is approved becomes a conformance fixture: its pack and
  expected outcomes live in `spec/conformance/`.
- A system used by two tiny games (or one tiny + one real game) becomes a
  module in `modules/`. Before that it stays game code.
- A real game starts as its tiny version first: play the tiny version, then
  expand one asset / one system at a time under the full playbook.

## Folder shape

```text
tiny-games/<slug>/
  game-brief.md      # short form
  pack/              # the data pack (spec format)
  assets.md          # the capped asset list
  build/             # playable build output
  evidence/          # 1:1 + 3x screenshots, test output
```
