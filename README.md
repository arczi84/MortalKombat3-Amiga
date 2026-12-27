# Mortal Kombat 3 for the Amiga

A port of Mortal Kombat 3 (Midway, 1995) for the Amiga, made from the PC version of the game.

This repository holds only the release: the program, its settings tool Konfig and the installer.
Nothing of the game is included. `Install-MK3` reads the game's graphics, sounds and music from
your own Mortal Kombat 3 PC CD (Midway / GT Interactive, USA, for Windows 95): a CD image (.cue
with its .bin files) or the disc in a CD drive.

## Requirements

- 68040 or 68060, or a PiStorm with Emu68
- AmigaOS 3.x, AmigaOS 4 or MorphOS
- RTG (CyberGraphX or Picasso96), AGA, or ECS/OCS
- about 450 MB of disk space with the music, or about 140 MB with the music compressed (IMA4)
- the Mortal Kombat 3 PC CD

## Release

`releases/amiga/MortalKombat3-1.0.2.1.zip`, and the same files unpacked in
`releases/amiga/MortalKombat3/`. How to install: `releases/amiga/MortalKombat3/ReadMe.txt` and
`doc/Install.txt`. The release can also be installed and updated with
[WARP HUB](https://github.com/cizar-szymon/Amiga_WarpHub),
or from Konfig's Update tab.

The optional HD packs (for CGX Scale: HD 2x with RTG 16 bit) are a separate download,
`MortalKombat3-1.0.2-HD.zip` on the [1.0.2 release page](https://github.com/arczi84/MortalKombat3-Amiga/releases/tag/v1.0.2).
Unpack them into the game's drawer (`hd/MK3HD2.PAK`, `hd/MK2HD.PAK`).
