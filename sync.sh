#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for cfg in sway waybar kitty mako swaylock swayidle kanshi mpv networkmanager-dmenu wofi; do
    [ -e "$HOME/.config/$cfg" ] && cp -r "$HOME/.config/$cfg" "$REPO_DIR/config/"
done

[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$REPO_DIR/zshrc"
[ -f "/etc/ly/config.ini" ] && sudo cp /etc/ly/config.ini "$REPO_DIR/etc/ly_config.ini"
[ -d "/etc/tlp.d" ] && sudo cp -r /etc/tlp.d/* "$REPO_DIR/etc/tlp.d/"
[ -f "/etc/sysctl.d/99-memory.conf" ] && sudo cp /etc/sysctl.d/99-memory.conf "$REPO_DIR/etc/"
sudo chown -R "$USER:$USER" "$REPO_DIR"

cd "$REPO_DIR"
git status -s
git add .
git commit -m "Sync dotfiles: $(date +%Y-%m-%d_%H:%M)" || echo "Няма нови промени за качване."
git push
