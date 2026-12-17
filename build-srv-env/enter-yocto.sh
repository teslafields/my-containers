#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-yocto-dev}"

# if [ -n "$SSH_AUTH_SOCK" ] && [ ! -S "$HOME/yocto-work/agent.sock" ]; then
#     ln -sf "$SSH_AUTH_SOCK" "$HOME/yocto-work/agent.sock"
# fi

# Check if the container is running
if [ "$(podman container inspect -f '{{.State.Running}}' "$CONTAINER_NAME" 2>/dev/null)" = "true" ]; then
    echo "Container '$CONTAINER_NAME' is already running."
else
    echo "Container '$CONTAINER_NAME' is not running. Starting it..."
    podman start "$CONTAINER_NAME"
fi

# Attach interactively (defaults to bash if no command is passed)
if [ $# -eq 0 ]; then
    exec podman exec -it "$CONTAINER_NAME" bash
else
    exec podman exec -it "$CONTAINER_NAME" "$@"
fi
