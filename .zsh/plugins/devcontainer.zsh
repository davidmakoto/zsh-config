export PATH="/home/david/.devcontainers/bin:$PATH"

# Kill docker containers and restart daemon
kill-docker-containers() {
    echo "Enter your password to restart Docker and kill containerd-shim..."
    sudo -v && \
    sudo systemctl stop docker && \
    sudo pkill -9 containerd-shim && \
    sudo systemctl start docker
}

# Full Docker Nuke
nuke-docker() {
    figlet "Current Docker Containers:"
    docker ps -a
    figlet "Password"
    sudo -v && \
    sudo systemctl stop docker && \
    sudo pkill -9 containerd-shim && \
    sudo systemctl start docker
    figlet "Docker compose down"
    docker compose down --rmi all --volumes
    figlet "Pruning"
    docker system prune -af
    figlet "Now empty?"
    docker ps -a
}

# DevContainer Commands
alias devcu='devcontainer up --workspace-folder .'
alias devce='devcontainer exec --workspace-folder . bash'
alias devcup='devcontainer up --workspace-folder . --remove-existing-container'
alias devcrebuild='devcontainer build --workspace-folder . --no-cache && devcontainer up --workspace-folder . --remove-existing-container'
alias dc-did-deb='devcontainer templates apply -w .'

devall() {
    nvm use node # 'node' is the zsh/nvm equivalent for latest
    devcontainer up --workspace-folder .
    devcontainer exec --workspace-folder . bash
}
alias dcall='devall'

dc() {
    devcontainer exec --workspace-folder . "$@"
}

vk() {
    devcontainer exec --workspace-folder . pnpm run dev
}
alias vibe-kanban='vk'

dcr() {
    docker compose run "$@"
}
