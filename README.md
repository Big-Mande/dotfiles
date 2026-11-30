# dotfiles

Neovim, kitty and bash config for Linux Mint.

```bash
git clone https://github.com/Big-Mande/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

`install.sh` installs apt packages, the tree-sitter CLI and 0xProto Nerd Font, then
symlinks `nvim/` and `kitty/` into `~/.config` and sources `.bashrc` from `~/.bashrc`.
Neovim itself is installed separately from the GitHub release tarball.

`archive/` holds the old Hyprland, Waybar and NixOS configs.

## Neovim layout

```
nvim/
├── init.lua
├── lazy-lock.json        plugin versions (commit after :Lazy update)
└── lua/
    ├── config/lazy.lua   plugin manager bootstrap
    ├── critch/
    │   ├── options.lua   editor settings
    │   ├── keymaps.lua   general keymaps
    │   └── lsp.lua       language servers + LSP keymaps
    └── plugins/          one file per plugin (or group), loaded automatically
```

## Languages

| Language   | Server         | Formatter    | Installed by       |
|------------|----------------|--------------|--------------------|
| C/C++      | clangd         | clang-format | mason              |
| Rust       | rust-analyzer  | rustfmt      | rustup             |
| Zig        | zls            | zig fmt      | zig / zls releases |
| Python     | basedpyright + ruff | ruff    | mason              |
| Bash       | bashls (+ shellcheck) | shfmt | mason              |
| TypeScript | ts_ls          | prettier     | mason              |
| Lua        | lua_ls         | stylua       | mason              |

## Keymaps

Leader is `Space`.

| Keys | Action |
|---|---|
| `<leader>pv` / `-` | File explorer (oil): edit the listing, `:w` to apply |
| `<leader>pf` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` / `fh` / `fr` / `fd` | Buffers / help / recent files / diagnostics |
| `<leader>pn` | Clear search highlight |
| `<leader>e` | Line diagnostics |
| `Ctrl-h/j/k/l` | Move between splits |
| `K` | Hover docs |
| `gd` / `gD` / `gi` / `go` | Definition / declaration / implementation / type definition |
| `gR` | References |
| `gs` | Signature help |
| `<leader>rn` | Rename |
| `F3` | Format |
| `F4` | Code action |
| `]h` / `[h` | Next / previous git hunk |
| `<leader>hp` / `hs` / `hr` / `hb` | Preview / stage / reset hunk, blame line |
| `ys` / `cs` / `ds` | Add / change / delete surrounding |

Completion (blink.cmp): `Ctrl-n`/`Ctrl-p` select, `Enter` accept, `Ctrl-Space` open,
`Ctrl-e` close, `Ctrl-u`/`Ctrl-d` scroll docs.
