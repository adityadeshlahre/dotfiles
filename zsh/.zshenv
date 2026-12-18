#              8
#              8
#.oooo. .oPYo. 8oPYo. .oPYo. odYo. o    o
#  .dP  Yb..   8    8 8oooo8 8' `8 Y.  .P
# oP'     'Yb. 8    8 8.     8   8 `b..d'
#`Yooo' `YooP' 8    8 `Yooo' 8   8  `YP'

export EDITOR=nvim
export MANPAGER='nvim +Man!'
export LESSHISTFILE=-

export HISTFILE=~/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000

export XDG_CACHE_HOME=${XDG_CACHE_HOME:="$HOME/.cache"}
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:="$HOME/.config"}
export XDG_DATA_HOME=${XDG_DATA_HOME:="$HOME/.local/share"}
export XDG_STATE_HOME=${XDG_DATA_HOME:="$HOME/.local/state"}

export THEOSHELL_TRASH_DIR="$XDG_DATA_HOME/theoshell/trash"
export ZSH_PLUGIN_DIR="$XDG_DATA_HOME/theoshell/zsh-plugins"

export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix --exclude ".git"'
export FZF_DEFAULT_OPTS='--layout=reverse --cycle --height=50% --margin=5% --border=double'

# Personal overrides
export THEOSHELL_TRASH_DIR="$XDG_DATA_HOME/mumbo/trash"
export THEOSHELL_CDF_DIR="$XDG_DATA_HOME/mumbo/cd-fav.txt"
export ZSH_PLUGIN_DIR="$XDG_DATA_HOME/mumbo/zsh-plugins"
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Personal additions
eval "$(/opt/homebrew/bin/brew shellenv)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

export JAVA21_HOME="$(brew --prefix openjdk@21)/libexec/openjdk.jdk/Contents/Home"
export JAVA_HOME="$JAVA21_HOME"
export PATH="$JAVA_HOME/bin:$PATH"

alias use-java21='export JAVA_HOME=$JAVA21_HOME && export PATH=$JAVA_HOME/bin:$PATH'
. "$HOME/.cargo/env"

# >>> lean-ctx shell hook >>>
# Passthrough stubs: ensure _lc/_lc_compress exist in ALL zsh contexts
# (non-interactive subshells, eval, agent harnesses) so aliases that
# reference them degrade gracefully instead of "command not found".
# The full shell-hook.zsh overrides these when loaded via .zshrc.
_lc()          { command "$@"; }
_lc_compress() { command "$@"; }
if [[ -z "$LEAN_CTX_ACTIVE" && -z "$LEAN_CTX_DISABLED" && -z "$LEAN_CTX_NO_HOOK" && -n "$ZSH_EXECUTION_STRING" ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"__CURSOR_SANDBOX"* ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"dump_zsh_state"* ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"lean-ctx hook "* ]] \
  && command -v lean-ctx &>/dev/null; then
  if [[ -n "$LEAN_CTX_AGENT" || -n "$CLAUDECODE" || -n "$CODEBUDDY" || -n "$CODEX_CLI_SESSION" || -n "$GEMINI_SESSION" ]]; then
    export LEAN_CTX_ACTIVE=1
    exec lean-ctx -c "$ZSH_EXECUTION_STRING"
  fi
fi
# <<< lean-ctx shell hook <<<
