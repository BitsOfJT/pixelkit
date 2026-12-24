# Style guide — the axes of pixel art

"Voxel", "sprite stack", "hi-bit", "2.5D" and "HD-2D" are not one menu. They live on **three separate axes**. Pick one value per axis; that combination is a style pack.

## Axis 1 — Fidelity: how big is the canvas, how many colours?

This is what "-bit" and "hi-bit" describe. It is **detail budget**, not technique.

| Tier | Typical sprite size | Palette | Feel | Examples |
|---|---|---|---|---|
| 1-bit / 8-bit | 8–24 px | 2–4 colours | Icons, chunky silhouettes, tile-based | NES era, Downwell |
| 16-bit | 24–64 px | 8–16 colours per sprite | Readable shapes, limited shading | SNES/Genesis era, Shovel Knight |
| Modern low-res | 16–40 px on a 320×180 canvas | 32–64 colours | Clean, sparse, readable | Celeste, Hyper Light Drifter, Katana Zero |
| **Hi-bit** | 96–256+ px | 64–256+ colours | Painting-like detail, every mark a hard pixel | Sea of Stars, Eastward, Blasphemous, Metal Slug |
| HD-2D | hi-bit sprites in a 3D world | unlimited | Pixel characters + modern lighting, DoF, bloom | Octopath Traveler, Triangle Strategy |

Notes: "-bit" numbers are historical marketing, not literal specs. **Hi-bit** = pixel art with the detail budget of illustration — faces, fingers, fabric folds, 4–8 tone ramps, coloured (not black) outlines, usually drawn at 480p–720p logical resolution and integer-scaled up. It is not a fixed resolution.

## Axis 2 — Technique: what is the object made of?

| Technique | Analogy | Rotation / motion | Best for | Failure mode |
|---|---|---|---|---|
| **Flat direct sprite** | a painting per pose | new drawing per frame/direction | characters, monsters, faces, UI | many directions × frames = expensive |
| **2D cutout rig** (Spine, bones) | shadow puppet | parts rotate/deform on a skeleton | modular outfits, reuse | puppet stiffness if motion isn't art-directed |
| **Sprite stack** | stack of clear sheets, each a slice | slices rotate + lift together → true turntable | props, machines, vehicles, furniture, turrets, buildings | organic characters: faces, hair, limbs go chunky/stepped |
| **Voxel** | LEGO sculpture | real 3D grid of cubes, live 3D lighting, free camera | dioramas, freely rotating/relit worlds | blocky characters; cost grows fast |
| **Pre-rendered 3D → sprites** | photos of a sculpture from 8 angles | fixed direction sheets | big detailed bosses/props on a budget | fixed angles, baked lighting |
| **Pixelated 3D** | live video through a pixel filter | anything a 3D engine can do | fully 3D games with a retro skin | crisp true pixel edges are hard |
| **HD-2D** | pixel puppets on a 3D stage | 3D world + 2D sprites + modern lighting | lush story games | not pure pixel art; heavy production |

A stack is **not** a voxel object. A stack is 2D slices faking a volume; a voxel is actual 3D cubes. You can bake a 3D/voxel master **into** a stack.

## Axis 3 — Projection: where is the camera?

Not a style at all — a viewpoint: side view, top-down, **3/4 top-down**, **isometric 2:1**, or full 3D.
- **2.5D** just means a 2D game presented with depth cues — almost every sprite-stack or tile world qualifies.
- **Isometric** is one specific projection, not a synonym for 2.5D.

## Naming the target look

Example: **"hi-bit 3/4 top-down 2.5D with a slice-stepped surface finish"** → Axis 1 = hi-bit; Axis 2 = direct sprites for organic characters + sprite stacks for rigid props, with visible slice banding as a surface treatment; Axis 3 = 3/4 top-down (not strict 2:1 iso).

## Choosing per asset class

- **Organic, expressive, needs a face and weight** → hi-bit **direct sprite** (drawn walk frames, or a carefully art-directed rig).
- **Rigid and must turn from any angle** → **stack**. 4-view carve for simple props; 3D→slice bake for hero props. Thin 1px slices for the smooth hi-bit version; thicker slices only if chunky banding is wanted.
- **Whole world needs real lighting, height and a free camera** → **voxel** or **pixelated 3D**; accept the cost jump.
- **Fastest beauty per hour** → hi-bit direct sprites staged on a hand-painted 3/4 ground, one strong light direction, locked palette, a few stacked hero props.

## Style pack anatomy

Each style pack locks:

1. **projection** (side / top-down / 3/4 top-down / iso-snap / free)
2. **native pixel density** (logical resolution + integer display scale)
3. **palette** + ramps (hue-shifted shadows, lit surfaces, reserved accents)
4. **light direction and shading model** (cel bands, how many values)
5. **outline rule** (colour, thickness, selective)
6. **technique matrix** — technique per asset class: character / enemy / prop / environment / FX
7. **banding rule** — allowed or not, thin 1px or chunky

## Starter packs (to be defined in `style-packs/`)

| Pack | Projection | Fidelity | Characters | Props | Feel |
|---|---|---|---|---|---|
| `amber-stack` | 3/4 top-down | hi-bit | direct hi-bit sprites | sprite stacks, visible slice banding | Voidfall current target: warm amber lit, violet-blue shadow, cyan accents |
| `clean-hi-bit` | 3/4 top-down | hi-bit | direct hi-bit sprites | direct sprites / thin stacks, no banding | painted environments, crisp |
| `voxel-diorama` | free 3D camera | voxel | voxel | voxel | live lighting, real shadows |
| `lowres-16` | side or top-down | 320×180, 16 colours | chunky direct sprites | chunky stacks | retro arcade |
| `hd-2d` | 3D stage | hi-bit sprites in 3D | hi-bit direct sprites | 3D lit objects | modern lighting on pixel sprites (high production cost) |

Palette and finishes are **not locked** until the Director locks them for a given game.
