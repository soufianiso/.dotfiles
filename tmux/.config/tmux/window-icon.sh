#!/usr/bin/env bash

cmd="$1"

case "$cmd" in
    nvim|vim)
        printf ""  # Neovim icon (Nerd Font)
        ;;
    htop|btop|top)
        printf ""  # Dashboard / monitoring
        ;;
    ssh)
        printf "󰣀"  # SSH icon
        ;;
    git)
        printf "󰊢"  # Git icon
        ;;
    less|more|man)
        printf "󰘚"  # Docs/page icon
        ;;
    lazydocker)
        printf "󰡨"  # Docs/page icon
        ;;
    zsh|bash|fish)
        printf ""  # Shell icon
        ;;
    go|npm|python|make)
        printf "󱓞"  # Default terminal icon
        ;;
esac
