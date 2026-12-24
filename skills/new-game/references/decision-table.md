# Decision table — answers → style pack, technique, modules

## Style pack by look

| Projection | Fidelity | Style pack | Characters | Props / set | Feel |
|---|---|---|---|---|---|
| 3/4 top-down | hi-bit | `amber-stack` | direct hi-bit sprites | sprite stacks, visible slice banding | warm amber lit, violet-blue shadow, cyan accents (Voidfall target) |
| 3/4 top-down | hi-bit | `clean-hi-bit` | direct hi-bit sprites | direct sprites / thin 1px stacks, no banding | painted environments, crisp |
| 3/4 top-down | low-res 16 | `lowres-16` | chunky direct sprites | chunky stacks | retro arcade |
| isometric 2:1 | hi-bit | `clean-hi-bit` (iso preset) | direct hi-bit sprites | sprite stacks | tactical / diorama |
| side view | low-res 16 / hi-bit | `lowres-16` or `clean-hi-bit` (side preset) | direct sprites with drawn frames | direct sprites / thin stacks | platformer / side-scroller |
| top-down | any | `amber-stack` or `clean-hi-bit` | direct sprites | stacks | survivors, twin-stick |
| free 3D camera | voxel | `voxel-diorama` | voxel masters | voxel | live 3D lighting, real shadows |
| 3D stage + 2D sprites | HD-2D | `hd-2d` | hi-bit direct sprites | 3D lit objects | Octopath-style (high cost) |

## Modules by core verb / loop

| Core verb / loop | Candidate modules | Notes |
|---|---|---|
| shoot enemies, survive | `waves`, `combat`, `score` | good first micro-game |
| explore, collect, deliver | `collect`, `inventory`, `interact` | cozy / exploration |
| arena deathmatch-style | `combat`, `spawners`, `score` | local or bots first |
| extract with loot | `extraction`, `loot`, `inventory`, `combat` | heavier — more modules |
| talk to characters | `dialogue`, `quests` | usually not kit-level; game code |
| turn-based fights | `turns`, `combat` | separate rules layer |
| race / drive | `vehicle` (not built) | note as kit gap |

## Runtime choice

| Answer | Runtime | Notes |
|---|---|---|
| web/TS | `web/` (reference) | fastest iteration, shareable builds, ply2d |
| Godot | `godot/` | native desktop, editor tooling; parity tested against same packs |
| both | web is reference; Godot must pass the same conformance packs | double implementation — only after the pack format survives a micro-game |

## Impossible or risky combinations — say so out loud

| The user asks for | Say this |
|---|---|
| hi-bit organic character that rotates freely like a 3D model | Visual-hull stacks wreck faces/hair; offer a direct hi-bit sprite with drawn directions, or accept the chunkier stack look |
| free 3D camera + pure flat 2D pixel sprites | Use `voxel-diorama` or `hd-2d`; flat sprites can't be re-lit or orbited |
| online multiplayer at commercial scale | Kit has no netcode; plan a dedicated game-specific system, not a module guess |
| both runtimes + everything at once | Web first as reference; port Godot after the pack format survives the first real game |
| a mechanic no module covers | List it in "Kit gaps" in the brief; do not quietly patch the runtime |
| a 10-minute walk, 500 assets, big scope for a first build | Cut to one benchmark scene first; expand only after it's approved |
