## Notes

Thanks to [elpepi21](https://github.com/elpepi21/NVForever/tree/newvitas-source) for New Vitas, the engine this port runs on, which fits a whole Fallout map into a handheld's memory, and to [LootJunkieAzza](https://github.com/LootJunkieAzza/NVForever) for NVForever, the clean-room game logic underneath it.

You need Fallout 3 from GOG or Steam. Convert it on a Windows PC with the steps at [fallout3-smart-pro](https://github.com/kal558/fallout3-smart-pro), then copy the converted `gamedata` folder to `ports/fallout3/gamedata/`. It needs about 9 GB on the card.

A new game starts at your birth, as on the PC. To skip the childhood and start at "Escape!", add the line `NVV_FO3_ESCAPE=1` to `ports/fallout3/settings.txt`.

`ports/fallout3/settings.txt` can make the game draw fewer pixels on slower devices: `NVV_SCALE=0.75`.

## Controls

| Button | Action |
|--|--|
| Left stick | Move |
| Right stick | Look |
| A | Use, talk, open |
| B | Pip-Boy (hold for the light) |
| X | Reload (hold to put the gun away) |
| Y | Jump |
| L1 | Crouch |
| L2 | Aim |
| R1 | V.A.T.S. |
| R2 | Fire |
| D-Pad up | Quick wheel |
| D-Pad down | Crouch |
| D-Pad left | Change ammo |
| D-Pad right | Stimpak |
| Start | Menu |

## Compile

On Windows, in Git Bash, with Rust, Zig and Python on the PATH:

```bash
git clone --recurse-submodules --branch source https://github.com/kal558/fallout3-smart-pro.git
cd fallout3-smart-pro
rustup target add aarch64-unknown-linux-gnu
bash build/build-arm.sh
```
