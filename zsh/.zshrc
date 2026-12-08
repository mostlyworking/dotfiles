# User-local CLI tools
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
export PATH="/opt/homebrew/bin:$PATH"

export VISUAL="nvim"
export EDITOR="nvim"
export GH_EDITOR="nvim"

bindkey -e

bindkey "\e[1;3D" backward-word
bindkey "\e[1;3C" forward-word

bindkey "\e^?" backward-kill-word

# History: large, shared live between tmux panes, no duplicates.
# A command that starts with a space is not saved (useful for one-off secrets).
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY EXTENDED_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:$HOME/.dual-graph"

# linear issue create: Short hand to create linear issue and open description in nvim
lic() {
local title="$1"
 
  if [ -z "$title" ]; then
    echo "❌ Error: You must provide a title."
    echo "Usage: lic \"Issue Title\" [--project \"Name\"] [--team XXX]"
    return 1
  fi

  shift # Remove the title from the list of arguments
  # Create a temp markdown file
  local tmpfile=$(mktemp /tmp/linear-issue-XXXXXX.md)

  # Open Neovim
  nvim "$tmpfile"

  # Read the file contents
  local desc=$(cat "$tmpfile")

  # If the file is empty (you aborted), cancel the creation
  if [ -z "$desc" ]; then
    echo "⚠️ Description is empty. Aborting issue creation."
    rm "$tmpfile"
    return 1
  fi

  # Create the issue passing the title, the nvim description, and flags
  linear issue create --title "$title" --description "$desc" "$@"

  rm "$tmpfile"
}

lazygit() {
    git add .
    git commit -a -m "$1"
    git push
}

export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
[ -f "$HOME/.config/stax/shell-setup.sh" ] && source "$HOME/.config/stax/shell-setup.sh" # stax shell-setup


# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


function agent() {
    local tmux_sess=$(tmux display-message -p "#S" 2>/dev/null || echo "default")
    local profile_name=$(echo "$tmux_sess" | tr ' .' '-')
    
    if [ "$profile_name" != "default" ] && [ ! -d "$HOME/.hermes/profiles/$profile_name" ]; then
        echo "🚀 First time in this tmux session! Creating isolated profile: $profile_name"
        hermes profile create "$profile_name" > /dev/null
        cp "$HOME/.hermes/config.yaml" "$HOME/.hermes/profiles/$profile_name/config.yaml" 2>/dev/null
        cp "$HOME/.hermes/.env" "$HOME/.hermes/profiles/$profile_name/.env" 2>/dev/null
    fi
    
    echo "🧠 Context locked to: $profile_name"
    
    local model_name=""
    local passed_args=()
    
    while [[ $# -gt 0 ]]; do
        if [[ "$1" == "--model" && -n "$2" ]]; then
            model_name="$2"
            shift 2
        else
            passed_args+=("$1")
            shift
        fi
    done
    
    if [[ -n "$model_name" ]]; then
        ollama launch hermes --model "$model_name" -- -p "$profile_name" -m "$model_name" chat "${passed_args[@]}"
    else
        ollama launch hermes -- -p "$profile_name" chat "${passed_args[@]}"
    fi
}

# Added by flyctl installer
export FLYCTL_INSTALL="$HOME/.fly"
export PATH="$FLYCTL_INSTALL/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# bat: same colours as delta
export BAT_THEME="Solarized (dark)"

# fzf: Ctrl-R fuzzy history, Ctrl-T fuzzy file pick (fd skips gitignored files, bat previews).
# Alt-C is off: zoxide's `zi` does the same, and Option types characters in kitty.
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
export FZF_ALT_C_COMMAND=""
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# direnv: loads a folder's .envrc when you cd in, unloads it when you leave (`direnv allow` once per .envrc)
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"

# yazi: `y` opens the file manager; quitting with q leaves you in the folder you were browsing
y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

# sesh: `sx` picks a project (tmux sessions + zoxide folders) and attaches to its tmux session.
# Inside tmux the same picker is prefix + s.
sx() {
  local sel
  sel="$(sesh list | fzf --no-sort --prompt 'session> ')" && sesh connect "$sel"
}

# Prompt (config in ~/.config/starship.toml)
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# Autosuggestions: grey ghost text from history; → accepts it.
# Colour 244 (mid grey) rather than the default 8, which is the background colour in Solarized dark.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=244"
[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] &&
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# zoxide: `z <part of path>` jumps to a frequent folder, `zi` picks one with fzf.
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"

# Syntax highlighting: must be sourced last so it sees every key binding defined above.
[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] &&
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
