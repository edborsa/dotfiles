# Brewfile: installed by run_onchange_before_10-brew-bundle.sh.tmpl.
# Never run `brew bundle cleanup` automatically; do it by hand.

# Bootstrap
brew "chezmoi"
brew "mise"

# Shell
brew "zsh"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "starship"
brew "direnv"
brew "fzf"
brew "zoxide"
brew "vivid"

# CLI tools
brew "age"
brew "bat"
brew "btop"
brew "curl"
brew "eza"
brew "fd"
brew "gh"
brew "git"
brew "git-delta"
brew "gnupg"
brew "htop"
brew "jq"
brew "just"
brew "lazygit"
brew "nmap"
brew "openssh"
brew "ripgrep"
brew "shellcheck"
brew "sops"
brew "tree"
brew "unzip"
brew "uv"
brew "wget"
brew "yq"
brew "ffmpeg"
brew "imagemagick"
brew "espeak-ng"
brew "beads"
brew "jira-cli"
brew "opencode"
brew "pnpm"

# Editor and editor tooling (Tool sources)
brew "neovim"
brew "tree-sitter-cli"
brew "cspell"
brew "prettier"
brew "eslint_d"
brew "stylua"
brew "lua-language-server"
brew "tailwindcss-language-server"
brew "gopls"
brew "black"
brew "isort"
brew "pylint"

# Containers and cloud
brew "colima"
brew "docker"
brew "docker-buildx"
brew "docker-compose"
brew "libpq"
brew "postgresql@18", restart_service: :changed
brew "pgvector"
brew "cloud-sql-proxy"
brew "kubernetes-cli"

# Services
brew "syncthing", restart_service: :changed

# Apps
cask "android-studio"
cask "bitwarden"
cask "codex"
cask "dbeaver-community"
cask "discord"
cask "figma"
cask "firefox"
cask "gcloud-cli"
cask "google-chrome"
cask "handy"
cask "keepassxc"
cask "obs"
cask "obsidian"
cask "omniwm" # trial replacement for AeroSpace; config in omniwm/
cask "raycast"
cask "slack"
cask "t3-code"
cask "tailscale-app"
cask "thunderbird"
cask "transmission"
cask "vlc"
cask "vorssaint"
cask "whatsapp"
cask "zoom"
cask "nikitabobko/tap/aerospace"
# Third-party taps: on a new machine run `brew trust --tap nikitabobko/tap` and `brew trust --tap xoshbin/asyar` before `chezmoi apply`.
tap "xoshbin/asyar"
cask "xoshbin/asyar/asyar"

# Fonts
cask "font-fira-code-nerd-font"
