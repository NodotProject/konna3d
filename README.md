# Konna3D

**A game about a frog, living near the ocean** - based on the original game, [Konna](https://tossu.itch.io/konna), by Tossu.

**Created using [Nodot](https://github.com/NodotProject/nodot), a node composition library for Godot 4**

[![Discord](https://img.shields.io/discord/1089846386566111322?label=Discord&style=for-the-badge&color=5865F2)](https://discord.gg/3bRsXswsfv)
[![](https://img.shields.io/mastodon/follow/110106863700290562?domain=https%3A%2F%2Fmastodon.gamedev.place&label=MASTODON&style=for-the-badge)](https://mastodon.gamedev.place/@krazyjakee)
[![](https://img.shields.io/youtube/channel/subscribers/UColWkNMgHseKyU7D1QGeoyQ?label=YOUTUBE&style=for-the-badge)](https://www.youtube.com/@GodotNodot)

Konna3D is a demonstration of how to use Nodot to create a game.

There are currently no published playable releases. To play, open this repository in Godot and run the main scene.

Features include:
- Third person character controller
- Locomotion (walking, jumping and swimming)
- Collectable items and an inventory.
- Various demonstrations of Nodot features including audio, spawning, interaction and signal handling.

## Contributing

### Requirements
- [Godot 4.5 or newer](https://godotengine.org/download/) (standard edition; .NET is not required for gameplay).
- [Blender](https://www.blender.org/download/) for importing the original .blend assets. Configure its executable in **Editor Settings → Filesystem → Import → Blender**.
- Native Godot FBX (ufbx) importing and built-in Jolt physics are used; no FBX2glTF converter or external Jolt extension is needed.

This project vendors Nodot 0.3 from upstream commit `a7dd0b6` (December 9, 2026), including its actual LFS assets. The game uses modern Nodot Collectable resources, inventory updates, third-person spring arm, interaction and state-machine APIs. Four small local compatibility fixes guard editor previews, free a detached camera and avoid resuming a water coroutine after scene unload.

The migration was exercised using Godot 4.8 and Blender 4.3.2 in headless mode. The game still needs visual/platform playtesting.

### Godot Addons (included in this repo)

- [Nodot](https://github.com/NodotProject/nodot)
- Freecam3D (optional editor/game tools)
- [AssetPlacer](https://cookiebadger.itch.io/assetplacer) is an optional map-editing addon, not included or needed to play.

### Controls
- WASD: move
- Space: jump / swim up
- Control: swim down
- Mouse: look; hold Z and scroll to zoom
- E: interact / fishing / enter or exit the boat

### Headless smoke test

After opening and importing the project in Godot, run:

```sh
godot --headless --path . --script res://tests/migration_smoke.gd
```

The test loads the real world and checks inventory/HUD, workshop trade, fishing,
mining, walking, swimming, and boat state transitions.

### Contribution Workflow

1. Fork the repository
2. Clone your fork to your local machine
3. Create a new branch for your feature
4. Make your changes
5. Commit and push your changes to your fork
6. Create a pull request from your fork to the [main repository](https://github.com/NodotProject/konna3d)
7. Wait for your pull request to be reviewed and merged

### Map Editing

The map is created in Godot primarily using the [AssetPlacer](https://cookiebadger.itch.io/assetplacer) addon. Carefully follow the installation instructions [here](https://cookiebadger.github.io/assetplacer-docs/installation.html).

## Asset Credits

Example model asset credits:
- https://quaternius.com ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- https://pixabay.com ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- https://opengameart.org/content/pickaxes-low-poly-pack ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- https://opengameart.org/content/modular-terrain ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- https://opengameart.org/content/wall-clock-3 ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- https://opengameart.org/content/metal-ingots ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- [Hansjörg Malthaner](https://opengameart.org/users/varkalandar) ([CC0](https://creativecommons.org/share-your-work/public-domain/cc0/))
- Music by [Oleksii Kaplunskyi](https://pixabay.com/users/lesfm-22579021/?utm_source=link-attribution&utm_medium=referral&utm_campaign=music&utm_content=116216)