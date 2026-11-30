#!/usr/bin/env bash
# Set up these dotfiles on Linux Mint / Ubuntu.
# Safe to re-run: existing files are backed up once, links are refreshed.
#
#   ./install.sh            install packages + link configs
#   ./install.sh --no-apt   skip the apt step (just link configs / fonts / tools)

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin"
FONT_DIR="$HOME/.local/share/fonts"
mkdir -p "$BIN" "$FONT_DIR" "$HOME/.config"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mwarning:\033[0m %s\n' "$*"; }

# --- 1. link configs ---------------------------------------------------------
link() {
    local src="$1" dest="$2"
    if [[ -L "$dest" ]]; then
        rm "$dest"
    elif [[ -e "$dest" ]]; then
        local backup
        backup="$dest.bak.$(date +%Y%m%d-%H%M%S)"
        warn "Backing up existing $dest to $backup"
        mv "$dest" "$backup"
    fi
    ln -s "$src" "$dest"
    info "Linked $dest -> $src"
}

link "$DOTFILES/nvim" "$HOME/.config/nvim"
link "$DOTFILES/kitty" "$HOME/.config/kitty"

# Keep Mint's default ~/.bashrc and source ours from it.
bash_line="[ -f \"$DOTFILES/.bashrc\" ] && . \"$DOTFILES/.bashrc\""
if ! grep -qF "$DOTFILES/.bashrc" "$HOME/.bashrc" 2>/dev/null; then
    printf '\n# personal dotfiles\n%s\n' "$bash_line" >>"$HOME/.bashrc"
    info "Added dotfiles .bashrc to ~/.bashrc"
fi

# --- 2. apt packages ---------------------------------------------------------
if [[ "${1:-}" != "--no-apt" ]]; then
    info "Installing apt packages (needs sudo)"
    sudo apt update
    sudo apt install -y \
        git curl wget unzip tar gzip build-essential \
        ripgrep fd-find xclip \
        python3 python3-venv python3-pip \
        nodejs npm \
        kitty tmux fontconfig
fi

# Mint names the fd binary `fdfind`; Telescope finds it either way, but `fd` is nicer to type.
if command -v fdfind >/dev/null && ! command -v fd >/dev/null; then
    ln -sf "$(command -v fdfind)" "$BIN/fd"
fi

# mason installs TypeScript/Bash servers and prettier with npm
if command -v node >/dev/null; then
    node_major="$(node --version | sed 's/^v\([0-9]*\).*/\1/')"
    if ((node_major < 20)); then
        warn "Node $(node --version) is old; some language servers may refuse to run."
        warn "Install a current LTS with nvm: https://github.com/nvm-sh/nvm"
    fi
fi

# --- 3. tree-sitter CLI (needed by nvim-treesitter to build parsers) ---------
case "$(uname -m)" in
    x86_64) ts_arch=x64 ;;
    aarch64) ts_arch=arm64 ;;
    *) ts_arch="" ;;
esac
if ! command -v tree-sitter >/dev/null && [[ -n "$ts_arch" ]]; then
    info "Installing tree-sitter CLI to $BIN"
    if curl -fsSL "https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-$ts_arch.gz" |
        gunzip >"$BIN/tree-sitter"; then
        chmod +x "$BIN/tree-sitter"
    fi
    if ! "$BIN/tree-sitter" --version >/dev/null 2>&1; then
        warn "The prebuilt tree-sitter binary doesn't run on this system."
        warn "Build it instead with: cargo install --locked tree-sitter-cli"
        rm -f "$BIN/tree-sitter"
    fi
fi

# --- 4. Nerd Font (kitty uses 0xProto Nerd Font) -----------------------------
if ! fc-list 2>/dev/null | grep -i "0xProto Nerd" >/dev/null; then
    info "Installing 0xProto Nerd Font"
    tmp="$(mktemp -d)"
    if curl -fsSL -o "$tmp/0xProto.zip" \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/0xProto.zip &&
        mkdir -p "$FONT_DIR/0xProto" &&
        unzip -oq "$tmp/0xProto.zip" -d "$FONT_DIR/0xProto"; then
        fc-cache -f "$FONT_DIR"
    else
        warn "Couldn't install the Nerd Font; icons will show as boxes until you do."
    fi
    rm -rf "$tmp"
fi

# --- 5. done -----------------------------------------------------------------
cat <<EOF

Done. Open a new terminal, then run \`nvim\`: plugins, language servers and
tree-sitter parsers install on first launch (watch :Lazy and :Mason).

Toolchains (install whenever you need them):
  Rust:  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
         rustup component add rust-analyzer      # gives rust-analyzer + rustfmt
  Zig:   download zig from https://ziglang.org/download/ and put it on PATH,
         then get the matching zls from https://github.com/zigtools/zls/releases
EOF
