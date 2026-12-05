> This branch is the engine and converter source. The port itself, in PortMaster's layout, is on [main](../../tree/main).

# Fallout 3 on New Vitas

The source of the [Fallout 3 port](../../tree/main). It's the [New Vegas port](https://github.com/kal558/newvegas-smart-pro/tree/source) (itself a port of [New Vitas](https://github.com/elpepi21/NVForever/tree/newvitas-source), the PS Vita engine) changed to read and play *Fallout 3*.

## What's different from the New Vegas port

- The converter finds and reads *Fallout 3* and its five add-ons.
- A new game starts at the beginning, your birth, and plays through the childhood chapters. `NVV_FO3_ESCAPE=1` in `settings.txt` skips them and starts at "Escape!".
- Skills, perks and the level cap follow *Fallout 3*. Those changes to [NVForever](https://github.com/LootJunkieAzza/NVForever) are in `build/fallout3-rules.patch`.
- A radio station that's switched off no longer broadcasts.

## Build it yourself

```bash
git clone --recurse-submodules --branch source https://github.com/kal558/fallout3-smart-pro.git
cd fallout3-smart-pro
rustup target add aarch64-unknown-linux-gnu
bash build/build-arm.sh
```

That's the handheld program, built on Windows with Git Bash, [Rust](https://rustup.rs), [Zig](https://ziglang.org) and Python. The converter tools are the `nvv-*` programs in `newvitas/crates`, and `etcconv` is a plain `cargo build --release`.

## Licence

GPL-3.0-or-later, like New Vitas: see [LICENSE](LICENSE). Not affiliated with or endorsed by Bethesda, ZeniMax, Microsoft or TrimUI.
