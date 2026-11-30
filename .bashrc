# Personal additions, sourced from ~/.bashrc by install.sh
# (Mint's default ~/.bashrc stays in place for prompt, completion, colors, etc.)

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
[ -d "$HOME/bin" ] && export PATH="$HOME/bin:$PATH"
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

export EDITOR=nvim
export VISUAL=nvim

# aliases
alias lsa='ls -a'
alias lsl='ls -l'
alias vim='nvim'
