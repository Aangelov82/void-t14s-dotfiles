#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for cfg in sway waybar kitty mako swaylock swayidle kanshi mpv networkmanager-dmenu wofi; do
    if [ -e "$HOME/.config/$cfg" ]; then
        rm -rf "$REPO_DIR/config/$cfg"
        cp -r "$HOME/.config/$cfg" "$REPO_DIR/config/"
    fi
done

[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$REPO_DIR/zshrc"

# System files are updated only if they are newer than the copy in the repository
if [ -f "/etc/ly/config.ini" ] && [ "/etc/ly/config.ini" -nt "$REPO_DIR/etc/ly_config.ini" ]; then
    sudo cp /etc/ly/config.ini "$REPO_DIR/etc/ly_config.ini"
fi
if [ -f "/etc/tlp.d/01-thinkpad.conf" ] && [ "/etc/tlp.d/01-thinkpad.conf" -nt "$REPO_DIR/etc/tlp.d/01-thinkpad.conf" ]; then
    sudo cp /etc/tlp.d/01-thinkpad.conf "$REPO_DIR/etc/tlp.d/01-thinkpad.conf"
fi
if [ -f "/etc/sysctl.d/99-memory.conf" ] && [ "/etc/sysctl.d/99-memory.conf" -nt "$REPO_DIR/etc/99-memory.conf" ]; then
    sudo cp /etc/sysctl.d/99-memory.conf "$REPO_DIR/etc/99-memory.conf"
fi

sudo chown -R "$USER:$USER" "$REPO_DIR" 2>/dev/null || true

cd "$REPO_DIR"
if [ -z "$(git status --porcelain)" ]; then
    echo "Everything is up to date — there are no new changes to upload."
    exit 0
fi

git status -s
git add .
git commit -m "Sync dotfiles: $(date +%Y-%m-%d_%H:%M)"
git push
echo "Done! The changes have been uploaded to GitHub."
