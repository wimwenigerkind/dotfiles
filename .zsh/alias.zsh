# General
# alias claude='~/.local/bin/claude'
alias ip='ipconfig getifaddr en0'
alias zshrcreload='source ~/.zshrc'
alias sc='zshrcreload'
alias dns-purge='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'

# Editors / Configs
alias wim='nvim'
alias ww='nvim'
alias sshconfig='nvim ~/.ssh/'
alias zshrcconfig='nvim ~/.zshrc'

# Navigation
alias cd='z' # zoxide
alias cl='cd && clear'
alias up='cd ..'
alias back='cd -'
alias cdir='cd "${_%/*}"'
alias ll='nu -c "ls"'

# Project shortcuts
# Go to the projects and pick one with fzf; Esc stays in the projects folder.
# An argument prefills the search and jumps straight in when only one project
# matches. DEV_DIR moves the projects on machines that keep them elsewhere,
# such as ~/dev on the worker.
goDev() {
  local root="${DEV_DIR:-$HOME/Development}" dir
  cd "$root" || return
  dir=$(find "$root" -mindepth 1 -maxdepth 1 -type d | fzf --query "${1:-}" --select-1) && cd "$dir"
}
alias goDownloads='cd ~/Downloads/ && sd'
alias goOneDownloads='cd ~/OneDrive/Downloads/ && sAll'
alias goOneDocs='cd ~/OneDrive/Documents/ && sAll'
alias goOneDev='cd ~/OneDrive/development/'
alias goSym='cd ~/SymfonyProjects/'
alias tf-init='touch {terraform.tf,provider.tf,variables.tf,main.tf}'

# Composer / Symfony / Shopware / PHP
alias c='composer'
alias cfix='composer update --lock --no-install --no-scripts'
alias bc='bin/console'
alias bcdmm='bin/console doctrine:migrations:migrate'
alias bccc='bin/console ca:cl:al'
alias bbs='bin/build-storefront.sh'
alias bba='bin/build-administration.sh'

# Docker
alias d='docker'
alias dup='docker compose up -d'
alias ddown='docker compose down'

# Funny
alias ssio='ssh'
