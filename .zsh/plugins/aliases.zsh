# Path and Env
export PATH="/home/david/.platformio/penv/bin:$PATH"
export OLLAMA_MODELS="/home/david/development/ollama-data/.ollama"

# Standard Aliases (Replacing Fish Abbrs)
alias dcu="docker compose up"
alias dcub="docker compose up --build"
alias dcud="docker compose up -d"
alias dcbnc="docker compose build --no-cache"
alias dcb="docker compose build"
alias dsp="docker system prune -af"
alias dcdcache2="docker compose down --rmi all --volumes"
alias dcd="docker compose down"
alias dpsa="docker ps -a"
alias o="ollama"
alias sourcezsh="source ~/.zshrc"
alias gpc="gh pr create --fill --web=false && gh pr merge --auto --merge"

# Docker Cleanup Chain
alias nuke-docker-abbr="kill-docker-containers && dcdcache2 && dsp && dpsa"

# gh pr commands
alias ghpr-auto="gh pr create --fill && gh pr merge --auto --delete-branch"

