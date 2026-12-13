# Ghostty and Neovim config

My terminal and editor setup for macOS.

- **Ghostty:** Monokai Pro Spectrum theme, 70% background opacity with blur, Courier Prime font, a cursor trail shader, and a transparent macOS titlebar.
- **Neovim:** LazyVim with the Monokai Pro Spectrum colorscheme and the file tree, tabs and status bar turned off for plain editing.

## Requirements

- macOS
- [Ghostty](https://ghostty.org) 1.3 or newer
- Neovim 0.10 or newer, with `git` available
- Homebrew (optional, used to install the fonts)

## Install

```bash
git clone <this-repo-url> ghostty-config
cd ghostty-config
./install.sh
```

The script backs up any existing `~/.config/ghostty/config.ghostty` and `~/.config/nvim` (renamed with a `.bak-<timestamp>` suffix), copies the configs into place, and clones the cursor shader pack into `~/.config/ghostty/shaders`.

Then quit Ghostty fully with Cmd+Q and reopen it. Run `nvim --headless "+Lazy! sync" +qa` once to install the Neovim plugins.

## Common changes

**Ghostty** (`ghostty/config.ghostty`):

- Opacity: `background-opacity` (0.7 now). Changing it needs a full restart of Ghostty.
- Font: `font-family` is Courier Prime. To use the macOS font, swap it for `Menlo`.
- Cursor trail: `custom-shader` lines. `cursor_warp.glsl` and `ripple_cursor.glsl` are active; `cursor_tail.glsl` is a comet-style alternative. Shaders in the shader pack can be stacked.
- Fullscreen: `macos-non-native-fullscreen = true` keeps background transparency in fullscreen. macOS native fullscreen turns it off.

**Neovim** (`nvim/lua/plugins/`):

- Theme: `monokai.lua` sets the filter. `personal-ui.lua` sets the colorscheme to `monokai-pro`. Set it back to `two-colour` to use the old theme.
- Plain editing: `minimal.lua` disables the file tree, tabs, status bar and start screen. Change `enabled = false` to `true` to bring any of them back.

## Notes

- The cursor shader pack is a separate project, [sahaj-b/ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders). This repo does not include a copy of it.
- `nvim/lazy-lock.json` pins the plugin versions. Update it with `:Lazy update` inside Neovim, then commit the change.
