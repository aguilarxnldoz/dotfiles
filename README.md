# Dotfiles (chezmoi)

Personal macOS dotfiles managed with [chezmoi](https://www.chezmoi.io/). This repository contains the source state for shell, terminal, prompt, editor, and a few CLI tool configurations.

## Overview

This repo is the chezmoi source directory (`~/.local/share/chezmoi`). Files here use chezmoi naming conventions and are applied to the home directory with `chezmoi apply`.

**Highlights:**

- **Shell:** Zsh + Oh My Zsh + Powerlevel10k
- **Terminal:** Ghostty
- **Editor:** Neovim (Lua, lazy.nvim-based config)
- **CLI tools:** neofetch, spotatui (template-managed config)
- **Management:** chezmoi source-state naming, ignore rules, and templating

## Repository Structure

```text
.
├── .chezmoiignore                      # Files/patterns chezmoi should not apply
├── .gitignore                          # Git ignore rules for this source repo
├── README.md                           # This document
├── dot_zshrc                           # -> ~/.zshrc
├── dot_p10k.zsh                        # -> ~/.p10k.zsh
└── dot_config/                         # -> ~/.config/
    ├── ghostty/
    │   └── config                      # Ghostty terminal configuration
    ├── neofetch/
    │   └── config.conf                 # Neofetch output/layout configuration
    ├── nvim/                           # Neovim configuration (see nvim/README.md)
    │   ├── init.lua
    │   ├── README.md
    │   ├── lazy-lock.json
    │   ├── dot_gitignore
    │   ├── after/
    │   │   ├── ftplugin/markdown.lua
    │   │   ├── queries/tsx/.keep
    │   │   ├── queries/typescript/.keep
    │   │   └── syntax/.keep
    │   └── lua/
    │       ├── config/                 # Core editor settings and keymaps
    │       ├── plugin/                 # lazy.nvim plugin specs (ui/syntax/lsp/edit)
    │       └── user/ui/.keep
    └── private_spotatui/
        └── private_config.yml.tmpl     # -> ~/.config/spotatui/config.yml (template)
```

## Chezmoi Naming Conventions

This repo uses chezmoi's source-state naming scheme:

| Source name/prefix | Meaning                                         | Example                     |
| ------------------ | ----------------------------------------------- | --------------------------- |
| `dot_`             | Maps to a leading `.` in the target path        | `dot_zshrc` -> `~/.zshrc`   |
| `private_`         | Applies stricter permissions (private file/dir) | `private_spotatui/`         |
| `.tmpl`            | Rendered as a chezmoi template                  | `private_config.yml.tmpl`   |
| `dot_config/`      | Maps to `~/.config/`                            | `dot_config/ghostty/config` |

Templates can use chezmoi variables (for example, `.chezmoi.hostname` and `.chezmoi.homeDir`).

## Managed Configurations

### Zsh (`dot_zshrc` -> `~/.zshrc`)

The shell configuration is built around Oh My Zsh and Powerlevel10k.

**Startup behavior:**

- Runs `neofetch` on shell start when available.
- Enables Powerlevel10k instant prompt (kept near the top of the file for fast prompt startup).

**Oh My Zsh setup:**

- `ZSH` path: `$HOME/.oh-my-zsh`
- Theme: `powerlevel10k/powerlevel10k`
- Plugins: `git`, `zsh-autosuggestions`
- Completion waiting dots enabled (`COMPLETION_WAITING_DOTS="true"`)

**Aliases:**

- `ls` -> `eza`
- `gcuts` -> `ghostty +list-keybinds --default`
- `mp` -> `multipass`
- `opc` -> `opencode`

**Custom shell functions:**

- `toipe()`: wraps the `toipe` command (when running in a TTY) to temporarily adjust terminal color slots for better contrast, then restores them.
- `cbonsai()`: extends `cbonsai` with custom presets:
    - `--blossom`: pink cherry blossom theme/colors
    - `--maple`: red/orange/yellow maple theme; uses a Python PTY wrapper to remap ANSI colors for a richer effect when possible, with a fallback mode

**Environment/tooling integration:**

- Sources `~/.p10k.zsh` if present.
- Loads Bun completions and adds Bun to `PATH` (`$HOME/.bun/bin`).
- Sets a customized `FZF_DEFAULT_OPTS` (rounded border, custom colors, layout/marker/pointer styling).
- Sources `$HOME/.local/bin/env` if present.

### Powerlevel10k (`dot_p10k.zsh` -> `~/.p10k.zsh`)

This file contains the Powerlevel10k prompt configuration generated/customized for the shell setup. It is sourced by `~/.zshrc` and controls prompt segments, styling, and behavior.

> Note: This is a large generated-style config file; edit it directly or via `p10k configure` (as referenced in `.zshrc`).

### Ghostty (`dot_config/ghostty/config` -> `~/.config/ghostty/config`)

Ghostty is configured with a compact, translucent macOS-friendly setup.

**Notable settings:**

- Font size: `13`
- Window padding: balanced, horizontal padding `5`
- Cell height adjustment: `30%`
- Cursor: block cursor with custom color (`#ec3257`)
- macOS titlebar style: `transparent`
- Background opacity/blur: `0.95` / radius `20`
- Theme: `Framer`
- Keybind: `super+\` -> `new_split:right`

### Neofetch (`dot_config/neofetch/config.conf` -> `~/.config/neofetch/config.conf`)

A customized neofetch layout/theme configuration that prints system info in a boxed, labeled format.

**Highlights:**

- Custom `print_info()` layout with "Software", "Hardware", and "Uptime" sections
- Explicit labels/icons and color styling for each field
- Shows distro, kernel, packages, shell, resolution, WM/theme/icons, terminal/font, host, CPU/GPU/memory/usage, uptime
- Uses ASCII backend by default (`image_backend="ascii"`)
- Distro ASCII colors customized (`ascii_colors=(1 1 1 1 1 1)`)

### Neovim (`dot_config/nvim/` -> `~/.config/nvim/`)

The Neovim config is Lua-based and organized around `lazy.nvim` plugin specifications. It has its own detailed documentation in [`dot_config/nvim/README.md`](dot_config/nvim/README.md).

**Entry point (`init.lua`):**

- Sets leader/local leader to Space
- Bootstraps `lazy.nvim` if missing (clones the stable branch into Neovim's data path)
- Loads plugin specs via `require("lazy").setup("plugin")`
- Loads core config via `require("config")`

**Core config (`lua/config/`):**

- `init.lua`: loads keymaps/options module, enables true color, sets GUI font/line numbers, applies custom foreground highlight module, and configures diagnostics
- `keymaps.lua`: editor options (tabs/backspace/cmdline/statusline behavior, cursorline, etc.) and keymaps (`gd`, line move, `<C-j>/<C-k>` scroll via neoscroll, `jj` to escape)
- `tokyogogh-foreground.lua`: custom foreground highlight behavior (applied on colorscheme)

**Plugin organization (`lua/plugin/`):**

- `ui/`: theme/UI plugins (oasis theme, alpha dashboard, neoscroll, tiny-cmdline, lualine, telescope, nvim-tree, icons, indent guides, etc.)
- `syntax/`: Treesitter and syntax/rendering plugins
- `lsp/`: Mason/LSP/completion/formatting-related plugin specs
- `edit/`: editing/navigation/git/commenting helpers

**Notes:**

- Plugin discovery is category-based (`plugin.ui`, `plugin.syntax`, `plugin.lsp`, `plugin.edit`).
- Some category `init.lua` files explicitly import a subset, but other spec files in the category may still be discovered by lazy.nvim.
- `lazy-lock.json` exists in the source tree, but the nvim config's `.gitignore` ignores it (plugin revisions are not pinned by this repo).

**Filetype/customization extras:**

- `after/ftplugin/markdown.lua`: Markdown-specific editing settings (wrap/linebreak/textwidth/formatoptions)
- `after/queries/{tsx,typescript}/.keep` and `after/syntax/.keep`: placeholders for local query/syntax overrides

### spotatui (`dot_config/private_spotatui/private_config.yml.tmpl` -> `~/.config/spotatui/config.yml`)

This is a chezmoi-templated spotatui configuration (private target path).

**Template values used:**

- `streaming_device_name: {{ .chezmoi.hostname }}`
- `local_music_path: {{ .chezmoi.homeDir }}/Music`

**Configured areas (high level):**

- **Keybindings:** navigation, playback, queue, panes/layout, search, settings, DJ/lyrics/recap features
- **Behavior:** UI/UX preferences, playback/streaming settings, update behavior, sorting defaults, layout sizing/positioning
- **DJ/agent integration:** `dj_backend: agent_cli`, agent command configured as `opencode` with model/timeout/batching settings
- **Theme:** custom color palette
- **MCP/streaming/media keys:** enabled in config (e.g., `mcp_enabled`, `enable_streaming`, `enable_media_keys`)

Because this is a personal app config, some values are machine/user-specific and rendered by chezmoi at apply time.

## Ignore Rules and Local-Only Files

### Chezmoi ignore (`.chezmoiignore`)

The following are excluded from chezmoi management/application:

- macOS metadata: `**/.DS_Store`
- Neovim runtime/dev paths in target config:
    - `.config/nvim/tests/`
    - `.config/nvim/.git`
    - `.config/nvim/dot_git/`
- spotatui credentials/runtime files:
    - `.config/spotatui/mcp.json`
    - `.config/spotatui/client.yml`
    - `.config/spotatui/config.yml.bak`
    - `.config/spotatui/.gitignore`

### Git ignore (`.gitignore`)

The source repo ignores:

- macOS metadata (`**/.DS_Store`, `dot_DS_Store`)
- `tmp`
- Homebrew lockfile (`Brewfile.lock.json`)
- `./git`
- spotatui credential/runtime files (mirrors sensitive/local exclusions)

## Usage (chezmoi)

Common commands when working with this repo:

```bash
# Inspect what would change
chezmoi diff

# Apply source state to the home directory
chezmoi apply

# Edit a managed file via chezmoi
chezmoi edit ~/.zshrc

# Add/update a file from the home directory into source state
chezmoi add ~/.config/ghostty/config
```

If you are working directly in this source directory, remember that chezmoi source filenames (e.g. `dot_*`, `private_*`, `.tmpl`) map to different target paths/names.

## Notes

- This README documents the configuration tracked in this repository; it does not install dependencies (Oh My Zsh, Powerlevel10k, Ghostty, Neovim, eza, fzf, bun, etc.).
- Some configs assume macOS and local tool availability.
- Sensitive/runtime spotatui files are intentionally excluded from management and version control.
