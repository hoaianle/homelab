#!/usr/bin/env bash

set -euo pipefail

SESSION_NAME="vps"

if ! tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
    # Updates window
    tmux new-session -d -s "$SESSION_NAME" -n "update" -c "$HOME"
    tmux send-keys -t "$SESSION_NAME:update" "clear" C-m
    tmux send-keys -t "$SESSION_NAME:update" -l \
        "sudo apt update ; sudo apt upgrade -y ; sudo apt autoremove -y"

    # Logs window with two panes
    tmux new-window -t "$SESSION_NAME" -n "log" -c "$HOME"
    tmux send-keys -t "$SESSION_NAME:log" "clear" C-m
    tmux split-window -h -t "$SESSION_NAME:log" -c "$HOME"
    tmux send-keys -t "$SESSION_NAME:log" "clear" C-m

    # Misc window
    tmux new-window -t "$SESSION_NAME" -n "misc" -c "$HOME"
    tmux send-keys -t "$SESSION_NAME:misc" "clear" C-m

    tmux select-window -t "$SESSION_NAME:update"
fi

exec tmux attach-session -t "$SESSION_NAME"
