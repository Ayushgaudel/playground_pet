KITHFELL SAMPLER · 02 Actions Rest And Play — Godot 4 drop-in

1. Copy every file in this folder into your Godot 4 project.
2. Add an AnimatedSprite2D and set its Sprite Frames to <character>.tres.
3. play("liedown_south") — every animation below is already named, ordered and sliced.

Characters (1): beagle
Animations per character (4): liedown_south, liedown_west, liedown_east, liedown_north
Cell: 128x128. Regions come from frames.json, which ships beside the art.

Set Filter to Nearest on the imported textures (Project Settings > Rendering >
Textures > Canvas Textures > Default Texture Filter = Nearest) so the pixels stay crisp.

These .tres files are loaded in a real Godot 4 headless run before this pack ships, and the
animation count, frame count and every atlas region are compared against this file.
