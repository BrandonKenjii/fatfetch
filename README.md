# Fatfetch

A fork of [Fastfetch](https://github.com/fastfetch-cli/fastfetch) that displays [`IMG_7465-Photoroom.png`](IMG_7465-Photoroom.png) instead of the OS logo when you run `fatfetch` — keeping everything else the same.

<img src="IMG_7465-Photoroom.png" alt="Fatfetch default logo" width="220" />

## What's different from Fastfetch

- **Binary name:** Builds and installs as `fatfetch` (leaving any system `fastfetch` installation untouched).
- **Embedded image logo:** `IMG_7465-Photoroom.png` is compiled directly into the `fatfetch` binary at build time, so `fatfetch` works from any directory without needing the repository on disk.
- **Native image rendering with fallbacks:**
  - Uses Kitty graphics protocol (Kitty, Ghostty, WezTerm, Konsole, Wayst, Warp), iTerm2 inline images, or Chafa where supported, with fastfetch's built-in image cache.
  - Falls back to truecolor Unicode half-blocks (`▀`/`▄`) on terminals without graphics protocol / Chafa support, and plain ASCII art in `--pipe` mode.
- **Aligned with your text:** Automatically sizes the image to match the module block height and aligns it flush with the system info output.
- **Drop-in config compatibility:** Checks `~/.config/fatfetch/config.jsonc` first, then falls back to `~/.config/fastfetch/config.jsonc`, replacing built-in OS logos from config while keeping all your modules, colors, formatting, and presets intact.

## Build & Install

### Dependencies

- CMake 3.21+, a C23-capable compiler (GCC 13+ / Clang 16+), Ninja or Make
- ImageMagick 7 (or 6) development headers on Linux (`imagemagick` on Arch, `libmagickcore-dev` on Debian/Ubuntu) for image decoding/scaling, plus `zlib` for compressed Kitty payloads

### Build and install to `~/.local/bin`

```bash
cmake -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_FLASHFETCH=OFF \
  -DCMAKE_INSTALL_PREFIX="$HOME/.local"
cmake --build build
cmake --install build
```

> If your system has Vulkan/OpenCL `.pc` files without headers installed, add `-DENABLE_VULKAN=OFF -DENABLE_OPENCL=OFF` to the configure step.

### Quick build & run

```bash
./run.sh
```

## Usage

- Run with your existing Fastfetch/Fatfetch config: `fatfetch`
- Run with default Fastfetch modules (ignoring config): `fatfetch --config none`
- Override logo dimensions or protocol:
  - `fatfetch --logo-height 16`
  - `fatfetch --logo-width 24`
  - `fatfetch --logo-type sixel` / `kitty` / `kitty-direct` / `kitty-icat` / `iterm` / `chafa`
- Override or disable the logo on the CLI:
  - `fatfetch --logo none`
  - `fatfetch --logo /path/to/other.png`
  - `fatfetch --logo arch`
- View all options: `fatfetch --help`

For full configuration, module, and formatting documentation, see the upstream [Fastfetch Wiki](https://github.com/fastfetch-cli/fastfetch/wiki/Configuration).

## Credits & License

Forked from [fastfetch-cli/fastfetch](https://github.com/fastfetch-cli/fastfetch). Licensed under the [MIT License](LICENSE).
