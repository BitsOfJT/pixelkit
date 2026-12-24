# Conversion, palette and stack carving

## Scripted native conversion (from raw master → game-ready)

Always a reproducible script (never hand-edited PNGs). Steps:

1. **Key** the flat background (magenta `#FF00FF`, pale gray, or green `#00FF00`) to alpha. Raise background tolerance a little if JPEG noise leaves a fringe.
2. **Crop** to the alpha bounding box with the margin rule.
3. **Scale** with Lanczos to the target height. Each native size (e.g. 128 and 256) is derived **independently** from the same raw master — never upscale a 128 to get 256.
4. **Quantize** to the shared palette (working default ~96 colours with reserved bright cyan, amber and skin accents — previous 48-colour test lost key detail). No dithering. Palette size is a visual decision, not a fixed law.
5. **Binary alpha** (no semi-transparent pixels).
6. **Pivot**: bottom-centre.
7. **Write** the native PNG(s) + `manifest.json`.

**Assertions (fail the build if any fail):** binary alpha, exact dimensions, colours within palette. Record settings in the manifest.

## Review sheet

- Native size and equal-height integer-nearest zoom, side-by-side with references.
- Inspect at gameplay size (128 px) as well as full size — if it only reads at full size it fails.
- Director approval is required before the asset enters `approved/`.

## Carving a sprite stack from a 4-view sheet

Tool: `views_to_slices.py` (Python 3 + Pillow + NumPy; vendored in the ply2d `sprite-stacking` skill).

```bash
python3 views_to_slices.py views.png slices.png \
  --slices 36 --shade 0.2 --preview check.png --html viewer.html
```

| Flag | Default | When to change it |
|---|---|---|
| `--slices N` | auto (36 if SIDE taller than 64 px) | 15–20 chunky, 26–48 hi-bit, native height for drawn sheets, `0` keeps raw pixels |
| `--order` | `auto` | `reading` forces TOP, SIDE, FRONT, BACK |
| `--round` | off | towers, balloons, pots, domes: clips slices to the ellipse the SIDE and FRONT spans describe |
| `--bevel N` | 0 | 1–2 chamfers harsh outer box corners without eroding flat walls |
| `--side-nose` | `left` | `right` if the SIDE view faces right |
| `--top-nose` | `auto` | **pass `down` for anything that is not a vehicle** |
| `--shade` | 0.2 | 0.12–0.15 richly shaded, 0.25 flat, 0 none |
| `--colours` | 24 | 32–48 for detailed hi-bit |
| `--bg-tol` | 28 | raise if JPEG noise leaves a fringe |
| `--dark-thresh` | 70 | `0` to keep outlines on very dark silhouettes |
| `--normals PATH` | none | smoothed normal-map strip for real-time lighting |
| `--emissive PATH` | none | luminous accent mask (lamps, screens, visors) |
| `--preview PATH` | none | check sheet to inspect before anything else |
| `--html PATH` | none | standalone interactive viewer |

## Carve check sheet inspection (mandatory)

Look at `check.png` right after carving:

- all four extracted views,
- 8-angle 360° seam sweep,
- 1:1 delivery-size readability tiles,
- exploded view,
- no isolated chunks, no "box for round object" errors, no blinking thin parts (thin parts must be at least 2 px).

Record the slice count actually used in the manifest.

## Renderer numbers (do not guess)

- `spacing = 1.0` art-pixel lift per slice; `squash = 0.75` for an angled top-down camera.
- Rotate slices about symmetric centres `(w - 1) * 0.5, (h - 1) * 0.5` with nearest sampling — avoids 0.5 px wobble at 90°/180°/270°.
- Wrap the whole stack in ONE 1 px outline, never per slice (per-slice outlines show seams).
- Validate `sheet.width % slices === 0` at load time.
- Y-sort whole stacks by their ground point; never interleave slices of two objects.
- Bake static stacks at load time when hundreds are on screen.
