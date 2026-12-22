# Kithfell Sampler (free)

**Free animal sprites for top-down RPGs, farming and cozy games: a draught horse from Kithfell 01, a beagle from Kithfell 02,
a red fox from Kithfell 03, and the beagle lying down from Kithfell 02 Actions, taken file for file from the paid Kithfell
packs.** Each animal faces 4 directions at 128x128, with an idle pose and a walk cycle (the horse walks in two of its four
facings here). Ready-made RPG Maker MZ character sheets for the beagle and the fox and Godot 4 SpriteFrames are included,
plus PNG frames, packed sheets and frames.json for Unity, GameMaker or any engine. Free, and licensed for commercial games.

This is a demo cut: one animal from each paid pack, at one size. Every image is a byte-for-byte copy of the file in the paid
pack its folder is named after. The paid packs carry the rest of each cast (4, 9 and 8 animals), a second size at 64x64,
the wildwood forage loop, the pets' eat and sleep actions, and the horse's other two walk facings.

---

## What is in the download

```
01_Companions_And_Beasts/   draughtHorse  idle, walk (9 frames) [south, east only]; 24 files
02_House_Pets/              beagle        idle, walk (6 frames); 38 files
03_The_Wildwood/            redFox        idle, walk (6 frames); 38 files
02_Actions_Rest_And_Play/   beagle        liedown (5 frames); 27 files

frames.json           a map of all 76 frame rectangles that sit on a packed sheet, by sheet
pack.json             the manifest: palette, grid, cast, which folder holds what
palette_master.json   the 224-colour Kithfell palette every image is drawn from
collection.json       which paid pack each folder comes from, with its page link
LICENSE.txt
Readme_for_Users.md
```

Inside the beagle, fox and lie-down folders:

```
128x128/frames/                individual PNGs, one per frame
128x128/sheets/                one packed sheet per animation
engine_import/godot/128x128/   <animal>.tres SpriteFrames, its sheets, README_Godot.txt
rpgmaker_mz/128x128/           $<Animal>.png, an RPG Maker MZ character sheet (beagle and fox)
frames.json  pack.json  LICENSE.txt
```

`01_Companions_And_Beasts/` holds the draught horse as individual PNGs only, under `128x128/frames/`: the standing pose in all four
facings and the 9-frame walk facing south and facing east. Its paid pack's sheets, RPG Maker sheet and
Godot file each hold all four walk facings, so they stay in the paid pack.

**110 images in total**, plus 3 Godot `.tres` files.

### The cast

| Animal | From | What it is | In this sampler |
| --- | --- | --- | --- |
| **Draught horse** | Kithfell 01: Companions and Beasts | A chestnut working horse on all four legs, with a flaxen mane and tail, feathered fetlocks and a brass-fitted headcollar. | standing pose x 4 facings; 9-frame walk facing south and east |
| **Beagle** | Kithfell 02: House Pets | A tricolour beagle with long drooping ears. | sitting pose and 6-frame walk, 4 facings |
| **Red fox** | Kithfell 03: The Wildwood | A red fox with a white-tipped brush. | sitting pose and 6-frame walk, 4 facings |
| **Beagle, lying down** | Kithfell 02 Actions: Lie Down, Sleep and Eat | the same beagle | 5-frame lie-down, 4 facings, played once |

All three share one 128x128 cell and the one Kithfell palette, but NOT one world scale: each is drawn large in its own cell,
as in its paid pack, so the beagle (90px wide) is drawn nearly as wide as the horse (97px). Scale them in your engine
if a scene needs true relative size.

---

## Sheet layout

Rows are in **RPG Maker character-sheet order**: row 0 SOUTH (down), row 1 WEST (left), row 2 EAST (right), row 3 NORTH
(up). **`<animal>_walk_sheet.png`** is 6 columns by 4 rows, frames 0 to 5, looping.
**`<animal>_idle_sheet.png`** is 1 column by 4 rows. **`beagle_liedown_sheet.png`** is 5 columns by 4 rows:
it starts from the sitting pose and ends lying flat, and is meant to play once, not loop (the Godot file has looping off).
`frames.json` gives every frame's exact rectangle.

**Mirrored side views**, measured on every frame of this download:
- Draught horse: the east and west **idle** are exact horizontal mirrors of each other.
- Red fox: the east and west **idle** and **walk** are exact horizontal mirrors of each other.

---

## Using it

**RPG Maker MZ.** Copy `$Beagle.png` and `$RedFox.png` from `rpgmaker_mz/128x128/` into your project's `img/characters/`
(2 sheets in all). Keep the `$` at the front of the name: it tells MZ the image holds ONE character (3 frames across,
4 directions down). At 128x128 these are large on MZ's 48px map grid, sized for a close camera or a big creature.

**Godot 4.** Copy everything in one `engine_import/godot/128x128/` folder into your project, add an `AnimatedSprite2D` and
set its Sprite Frames to `<animal>.tres`. Every animation is already named (`idle_south`, `walk_east`, `liedown_west` and so
on). Set the default texture filter to Nearest so the pixels stay crisp. These `.tres` files list only what this sampler
ships; the paid pack's `.tres` for the same animal lists everything it has, so if you buy the pack later, use its file instead.

**Unity, GameMaker and anything else.** Use the packed sheets or the individual frames; `frames.json` has the x, y, w and h
of every frame that sits on a sheet, by name. The horse's frames are named `draughtHorse_<animation>_<facing>_<index>.png`.

---

## The consistency proof

Every row is a mechanical check over the files in this download, re-run before release.

| Asserted | Result |
| --- | --- |
| Every opaque pixel falls inside the 224-colour palette | **PASS**, **911,982 opaque pixels** |
| Alpha is strictly binary, no soft edges or stray anti-aliasing | **PASS**, **4,489,216 pixels** |
| Every `.png` really is a PNG and every frame is exactly one 128x128 cell | **PASS**, 110 images |
| Every animation that sits on a sheet is mapped in every facing it ships | **PASS**, **228 frame checks** |
| Every folder's palette sits inside the master palette, and no image lies outside a folder | **PASS**, 814 checks |
| The three animals' outlines differ by at least 25% in every facing | **PASS**, 12 readings, closest 37.0% |

---

## The full Kithfell line (paid)

- **Kithfell 01: Companions and Beasts.** Four large animals: herd dog, draught horse, brown bear and mane lion. Idle and a 9-frame walk in four directions, at 128x128 and 64x64, with RPG Maker MZ sheets and Godot files. https://csaf.itch.io/kithfell-01-companions-and-beasts
- **Kithfell 02: House Pets.** Nine pets: three cats, three dogs (beagle, corgi, westie), a rabbit, a ferret and a hedgehog. Idle and a 6-frame walk in four directions, at 128x128 and 64x64. https://csaf.itch.io/kithfell-02-house-pets
- **Kithfell 03: The Wildwood.** Eight woodland animals: a stag and hind, boar, wolf, fox, badger, squirrel and rat. Idle, a 6-frame walk and a head-down forage, at 128x128 and 64x64. https://csaf.itch.io/kithfell-03-the-wildwood
- **Kithfell 02 Actions: Lie Down, Sleep and Eat.** All nine house pets lie down, sleep and eat, in four directions, at 128x128 and 64x64. https://csaf.itch.io/kithfell-02-actions-rest-and-play
- **The Kithfell Collection.** Kithfell 01, 02 and 03 in one download, 21 animals. https://csaf.itch.io/kithfell-collection

Follow https://csaf.itch.io to hear when the next Kithfell pack ships.

---

## Licence

**Free, and commercial use is permitted**, in any number of games, with no attribution required and no royalty. You may
modify, recolour, re-cut and extend the art. You may not resell or redistribute the sprites as an asset pack, this free one
included; share the page link instead. Full terms in `LICENSE.txt`.

## AI disclosure

**These sprites were generated with an AI image model (PixelLab), then palette-locked, cut, assembled and verified by our own
tooling.** The itch.io page carries the Generative AI tag for exactly this reason. The proof table above is what we offer
against the fear that frame 40 will not match frame 1: every row is checked mechanically, and every frame was also looked at
before release.

---

*Kithfell Sampler · Core Systems Asset Factory*
