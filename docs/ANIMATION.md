# Animation — the missing lane (Phase 2.5)

The static pipeline (brief -> master -> conversion -> scene) gets an asset
*into* the game. This lane gets it *moving*. It sits between Phase 2
(game-ready) and Phase 3 (integrate): no asset is "game-ready" if its job
needs motion and it has no approved animation.

**Core rule: animation is authored from the approved static asset. It is
never generated as a multi-frame sheet in one shot.**

## Motion by technique — pick the right kind

| Technique | Motion is... | How |
|---|---|---|
| Direct sprite (characters, organic) | drawn frames | keys-first frame animation, below |
| Sprite stack (props, machines) | code, not frames | rotate slices; add bob / lean / roll / squash in the runtime — no frame sheets |
| Tiles / environment | mostly none | palette cycle or 2-4 frame loops only (water, glow) |
| FX | strips or code | short binary-alpha strips (4-8 frames) or parametric (particles, flashes) |

Do not frame-animate a stack, and do not code-animate a face.

## Direct-sprite frame animation — the steps

1. **Start from the approved static sprite only.** Shared across every frame:
   one scale, one palette (exact hex set), one canvas size, one pivot,
   feet on one shared baseline. A frame that breaks any of these fails.
2. **Motion reference first.** Pick one: a video / GIF reference, an existing
   cycle from the library, or the 4 key poses sketched by hand. No reference,
   no animation — this is the gate the playbook was missing.
3. **Keys first.** Draw / generate the key poses only and loop them at
   native size before any in-betweens exist.
   - Walk: 8 keys = 2 steps x (contact, down, passing, up).
   - Ship target: 12 frames per direction (8 keys + 4 in-betweens).
     16 is the ceiling. 24 unique frames is a film number, not a game walk.
   - Playback: 8-12 fps for walks; stride length must match in-engine move
     speed or the feet slide.
   **Gate A — Director approves the key loop** (at native size, at speed).
4. **In-betweens + cleanup, in this order:** plant the contact foot (no slide
   across the stride), lock the baseline, remap every frame to the approved
   palette, check silhouette consistency frame-to-frame, then bob / arm swing
   / secondary motion last.
5. **One direction first.** Prove south (or the game's primary facing) end to
   end. Only then do the other directions, reusing the approved cycle's
   timing and frame count. Never batch all 8 directions unproven.
6. **Sheet + manifest.** Pack frames into a sheet and write `anim.json`:
   frame rects, fps, loop point, pivot (constant), baseline y, stride length
   (px per cycle) so the runtime can sync speed to motion.
   Assertions (automated, fail the build): identical canvas + palette per
   frame, baseline variance = 0 on contact frames, no colours outside palette.
7. **In-engine test.** Play it in the benchmark scene at gameplay distance
   and real move speed — not zoomed, not as a strip.
   **Gate B — Director approves the moving character in the scene.**
   A pretty frame strip is not an approved animation.

## Frame budgets (starting defaults, per direction)

| Action | Frames | FPS | Notes |
|---|---|---|---|
| Idle | 2-4 | 4-6 | breath / bob only; stacks do this in code |
| Walk | 8 keys -> 12 ship | 8-12 | stride-synced to move speed |
| Run | 8-12 | 12-16 | walk cycle retimed is not a run — new keys |
| Attack / use | 4-8 | 12+ | anticipation, strike, recover must read |
| Hit / death | 3-6 | 10-12 | hit flash is code, not frames |

## Scripts this lane needs (pipeline/)

- `anim_sheet.py` — frames -> sheet + `anim.json` manifest, with the
  assertions above.
- `anim_preview.py` — loop GIF at native size + slow-motion version +
  contact-sheet strip, from the same frames (evidence, not the source).
- `baseline_check.py` — contact-foot and baseline report per cycle.

## Status words

An animation is `approved` only after Gate B. Keys alone are `under review`.
A generated sheet with no key loop approval is `reported`, never `verified`.
