# Prompt templates for the image model

All prompts: name attached references `@Image1`…`@Image10` in the exact attachment order. Request one flat keyable background. One isolated subject per image unless the asset is deliberately a sheet. No text, labels, frames, floor, cast shadows or gradients.

## 1. Direct hi-bit character sprite (single pose)

```
One isolated full-body pixel-art game sprite of <SUBJECT> from @Image1<and @Image2>, keeping its exact appearance, proportions and costume from those references: <key identity details — hair, face, outfit, colours, gear, boots>. This is a gameplay sprite, not concept art, not a turnaround sheet and not a scene. The figure stands <POSE> with <stance/arms>, full body from crown to soles, camera raised roughly <25–30> degrees, viewing from <FRONT THREE QUARTERS>, facing <toward screen-right and slightly toward the camera>, orthographic <isometric/3-4> action-game view, centred with clear margin all around. Render it in the <STYLE PACK> finish of @Image2: crisp hand-authored pixel clusters at the magnification of a logical native pixel grid, hard selective outlines, hard cel-shadow clusters, clean edges, deliberate bright highlights<, and clearly visible stepped horizontal pixel-slice layering across the hair, cloth, armour and boots — only if the style pack asks for banding>. Rich restrained palette: <warm lit surfaces, cool shadow sides, small saturated accents>. Background: one completely flat solid pure magenta (#FF00FF) with no gradient, floor, contact shadow, glow, vignette, text, labels, frame or second figure; do not use magenta anywhere in the character. Avoid soft anti-aliased edges, glossy 3D render, toy look, chibi proportions, noisy grain and random stippling. At native 128-pixel-tall gameplay scale, the face, eyes, hands and gear must still read clearly.
```

Iteration: re-send the previous result and name ONE change per edit.

## 2. 4-view orthographic sheet (for sprite-stack carving)

Order is fixed: **TOP, SIDE, FRONT, BACK** left → right. TOP front points down; SIDE front points left.

```
Chunky pixel-art orthographic model sheet of <SUBJECT>: <short shape description: stocky humanoid combat automaton, pearl-cream segmented armour, violet-blue shadow sides, glowing cyan visor slit, amber reactor core, etc.>, drawn in the pixel-cluster finish of @Image1 with hard stepped colour bands, <clearly visible stacked horizontal slab layers across every form — only if the style pack asks for banding>, crisp specular pixels and <accent colours>. Four separate views of the same object in one clean horizontal 1x4 row on a completely flat solid pale-gray background, in this order from left to right: 1. TOP view looking straight down, front pointing down; 2. SIDE view, front pointing left; 3. FRONT view; 4. BACK view. Strictly orthographic: zero perspective, zero tilt, zero three-quarter angle. Identical scale across all four views so height, width and depth match pixel for pixel. Bold 1px dark outline around each view, solid flat colour clusters, crisp internal panel shading, zero anti-aliasing, zero soft edges, zero cast ground shadows, zero gradients, zero grid lines, zero text, zero labels, no border or frame, generous empty space between the four views. Lighting split as in @Image1: <warm highlights against cool shadow>.
```

Gate before carving: orientation · proportions match pixel-for-pixel · hard edges only · round parts outlined in TOP or carved with `--round` · gaps must reach the outside of the view. If it fails, regenerate or redraw the sheet — don't carve harder.

## 3. Sheet background and view rules

- Background: completely flat solid pale gray (easier for high-detail sheets) — the carver keys flat white/gray/transparent.
- No floor, no cast shadows, no grid.
- Same scale in all four views; generous empty gaps between them.
- Slice count by tier from the SIDE view's height: 15–20 chunky retro · 26–44 detailed hi-bit · 36–56 showcase.

## 4. What not to ask the image model for

- Transparency, layers, masks, seeds, 3D files.
- A 16-frame walk cycle in one picture → banned; animate from a motion reference with the Director's gate.
- More than one subject (unless doing a lineup sheet on purpose).
- "Just like this style" with no style reference attached — attach the reference as `@ImageN`.
