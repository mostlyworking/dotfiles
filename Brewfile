# What the configs in this repo use, then everyday tools at the bottom.

tap "cesarferreira/tap"
tap "schpet/tap", trusted: true
tap "workos/tap"

# kitty/ (kitty.app may already exist from kitty's own installer; the cask refuses to overwrite it)
cask "kitty" unless File.exist?("/Applications/kitty.app")

# tmux/
brew "tmux"

# nvim/ (LazyVim, plus what Mason needs to install language servers)
brew "neovim"
brew "ripgrep"
brew "fd"
brew "fzf"
brew "tree-sitter-cli"
brew "luarocks"
brew "node"

# git/
brew "gh"
brew "git-delta"
brew "git-lfs" # .gitconfig marks the LFS filter as required
brew "git-xet"

# zsh/
brew "cesarferreira/tap/stax", trusted: true
brew "schpet/tap/linear"
brew "libpq"
brew "uv"
brew "zoxide"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "starship"
brew "bat"
brew "direnv"
brew "sesh"
brew "yazi"
cask "orbstack"

# gh-dash/ (diff viewer for PR reviews)
brew "diffnav"

# btop/, htop/, visidata/
brew "btop"
brew "htop"
brew "visidata"

# Links the folders in this repo into $HOME
brew "stow"

# Everyday tools, not tied to a config here
brew "docker" # CLI only; OrbStack runs the engine
brew "rust"
brew "pandoc"
brew "ffmpeg"
brew "typst"
brew "rclone"
brew "cloudflared"
brew "hyperfine"
brew "jless"
brew "tealdeer"
brew "railway"
brew "workos/tap/workos"
cask "1password-cli@beta"
cask "dotnet-sdk"
