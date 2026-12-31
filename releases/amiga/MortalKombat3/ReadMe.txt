Mortal Kombat 3 for the Amiga 1.0.5

What it is
  A port of Mortal Kombat 3 (Midway, 1995) for the Amiga, made from the
  PC version of the game. This archive holds only the program: the game's
  graphics, sounds and music are read from your own Mortal Kombat 3 PC CD
  (Midway / GT Interactive, USA, for Windows 95). Nothing of the game is
  included.

Requirements
  - 68040 or 68060, or a PiStorm with Emu68
  - AmigaOS 3.x, AmigaOS 4 or MorphOS
  - RTG (CyberGraphX or Picasso96), AGA, or ECS/OCS; on a PiStorm also
    OGLES2 (ogles2.library 1.3 or newer)
  - about 450 MB of disk space with the music, or about 140 MB with the
    music compressed (IMA4)
  - the Mortal Kombat 3 PC CD: a CD image (.cue with its .bin files) or
    the disc in a CD drive

Installing
  1. Unpack this archive where the game should live, e.g. Games:
  2. Double-click Install-MK3 in the MortalKombat3 drawer and choose
     where to install (in this drawer, or in another one, where the game
     is copied) and where the data comes from:
     - a CD image: everything is read, the music included; you choose
       uncompressed music (best sound) or IMA4 (about 8 times smaller);
     - the disc in a drive: the data is copied; the music either plays
       from the disc (turn CD audio on in Konfig, Audio tab) or is read
       from it now as WAV or IMA4, as from an image.
     After a successful install Install-MK3 removes itself and
     mk3-extract from the drawer.
  More detail, and how to install from a Shell: doc/Install.txt

Playing
  1. Start Konfig, pick a preset on the Presets tab (FULL, High, Medium
     or Low) to match your Amiga, and press Fight!. Later you can also
     double-click MortalKombat3 directly.
  2. F10 quits the game at once.
  All settings are kept in MK3.ini; Konfig changes them for you.

OGLES2 (PiStorm)
  Pick Display: OGLES2 on Konfig's Video tab. The GPU scales the picture
  to 1920x1080. Shader chooses the filter (CRT, scanlines and others) and
  also lists the files in the glsl drawer; more single-pass RetroArch
  .glsl files can be copied there (their first start takes longer, the
  Amiga compiles them). GL aspect: 4:3, 4:3 sharp, or 16:9, which shows
  more of the arena; the game then runs MortalKombat3-wide by itself.

Updates
  Konfig's Update tab checks GitHub for a newer version and installs
  it (mk3update). Your MK3.ini is kept.

Optional extras (not on the PC CD)
  - MK2 extras: the arenas Kombat Tomb, The Pit II and MK2 Portal,
    Classic Sub-Zero and MK2 Jax. They are read from your own
    Mortal Kombat II arcade ROM set (MAME mk2, rev L3.1, the file
    mk2.zip): Install-MK3 asks for it, or use Konfig's Addons tab.
  - HD packs (a separate download, about 110 MB): unpack them into this
    drawer (hd/MK3HD2.PAK, hd/MK2HD.PAK) and pick CGX Scale: HD 2x on
    Konfig's Video tab with RTG 16 bit. 640x480 with redrawn fighters
    and arenas; for fast Amigas with plenty of Fast RAM (e.g. PiStorm).
  - planar (the AGA Planar and Dual PF renderers): without it the AGA
    renderer uses C2P.

What changed: ChangeLog.txt
Debug log to a Windows PC: PC/README.txt
