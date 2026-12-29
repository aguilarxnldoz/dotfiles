# Neovim configuration

This is a personal Neovim configuration organized around lazy.nvim plugin
specifications. The configuration was reviewed with Neovim 0.13.0; this is not
a statement of the minimum supported version.

## Startup

1. `init.lua` sets the leader and local leader to Space.
2. It checks for lazy.nvim in Neovim's data directory and clones it if missing.
3. It adds lazy.nvim to the runtime path and calls `lazy.setup("plugin")` to
   discover plugin specifications. Plugins can load at startup or later,
   depending on their specifications.
4. It loads `lua/config/init.lua`, which loads general settings, mappings,
   diagnostics, and the custom foreground highlights.

Some plugins and filetype settings load after these steps in response to events
or when a matching file is opened. Starting the configuration on a new machine
can download plugins and other tools; it is not a read-only operation.

## Finding settings

| Location | Contents |
| --- | --- |
| `init.lua` | Leaders, lazy.nvim bootstrap, and startup entry point. |
| `lua/config/init.lua` | General settings, diagnostics, and foreground setup. |
| `lua/config/keymaps.lua` | Editor options and general mappings. |
| `lua/config/tokyogogh-foreground.lua` | Custom foreground highlights, reapplied on `ColorScheme`. |
| `lua/plugin/edit/` | Editing plugin specifications. |
| `lua/plugin/lsp/` | Language servers, completion, and formatting specifications. |
| `lua/plugin/syntax/` | Tree-sitter and syntax-related specifications. |
| `lua/plugin/ui/` | Theme, dashboard, navigation, and other UI specifications. |
| `after/ftplugin/` | Filetype-specific settings, applied when that filetype loads. |
| `tests/` | Configuration checks, including async/await highlighting. |

Plugin-specific mappings and settings can also live in the relevant plugin's
specification rather than in `keymaps.lua`.

## Completion

`init.lua` sets `vim.g.completion_engine` to either `"native"` or `"cmp"`.
Native Neovim LSP completion is the default. Change it to `"cmp"` to re-enable
the nvim-cmp setup, then restart Neovim. The cmp LSP capabilities are configured
only in cmp mode.

## Plugin discovery

`lua/plugin/init.lua` imports the four plugin categories. When lazy.nvim imports
a category, it discovers its `init.lua` and other top-level Lua specification
files. A category's explicit import list is therefore **not an allowlist** of
all specifications discovered there. For example, `lua/plugin/lsp/init.lua`
returns an empty table, but the other LSP specification files are still
discovered. Individual specifications can also declare dependencies and load
triggers.

`lazy-lock.json` is ignored by Git, so plugin revisions are not pinned by this
repository and installations at different times can resolve different versions.

## Tree-sitter

This config uses the `main` branch of `nvim-treesitter`, which requires Neovim
0.12+ and `tree-sitter-cli` 0.26.1+ in `PATH` (`brew install tree-sitter-cli` on
macOS). The parser list is installed asynchronously on startup; new machines
need to finish the installs and restart Neovim before highlighting is available
for every language. `:TSUpdate` updates installed parsers to match the plugin's
queries after upgrading the plugin.

The config starts Neovim's Tree-sitter highlighting for any filetype with an
available parser and enables the plugin's indentation where it has a query.
`queries/vim/matchup.scm` adapts vim-matchup to the newer Vim parser; remove it
when vim-matchup's upstream query supports that parser. To check the migration:

```sh
nvim --headless -u init.lua -i NONE -n -l tests/treesitter-migration.lua
nvim --headless -u init.lua -i NONE -n -l tests/markdown-code-fences.lua
nvim --headless -u init.lua -i NONE -n -l tests/async-await-highlight.lua
```
