#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== 1. Инсталиране на пакети от Void XBPS ==="
sudo xbps-install -Syu
sudo xbps-install -Sy \
  sway waybar wofi kitty mako swaylock swayidle kanshi autotiling \
  grim slurp wl-clipboard brightnessctl \
  pipewire wireplumber pipewire-pulse pavucontrol \
  NetworkManager python3-gobject libnm network-manager-applet git \
  bluez blueman libspa-bluetooth \
  thunar thunar-archive-plugin thunar-volman file-roller gvfs gvfs-mtp udisks2 android-udev-rules unzip 7zip \
  mpv mesa-vaapi libreoffice libreoffice-gtk3 gthumb stellarium mousepad \
  zsh zsh-autosuggestions zsh-syntax-highlighting \
  tlp zramen stress-ng python3-pipx libnotify \
  linux-firmware-amd xdg-desktop-portal xdg-desktop-portal-wlr \
  font-ibm-plex-ttf font-atkinson-hyperlegible nerd-fonts-symbols-ttf papirus-icon-theme

echo "=== 2. Активиране на Runit услуги ==="
sudo rm -f /var/service/dhcpcd /var/service/wpa_supplicant
for svc in NetworkManager bluetoothd tlp zramen; do
    [ -d "/etc/sv/$svc" ] && sudo ln -sf "/etc/sv/$svc" /var/service/
done

echo "=== 3. Потребителски групи и Zsh ==="
sudo usermod -aG network,bluetooth,video "$USER"
if [ "$SHELL" != "/bin/zsh" ] && [ -x /bin/zsh ]; then
    chsh -s /bin/zsh
fi

echo "=== 4. Копиране на потребителски конфизи, шрифтове и тапети ==="
mkdir -p "$HOME/.config" "$HOME/.local/share/fonts" "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots"
cp -r "$REPO_DIR/config/"* "$HOME/.config/"
[ -f "$REPO_DIR/zshrc" ] && cp "$REPO_DIR/zshrc" "$HOME/.zshrc"
[ -d "$REPO_DIR/fonts" ] && cp -r "$REPO_DIR/fonts/"* "$HOME/.local/share/fonts/" && fc-cache -fv

echo "=== 5. Инсталиране на външни инструменти ==="
if [ -f "$REPO_DIR/local_bin/networkmanager_dmenu" ]; then
    sudo cp "$REPO_DIR/local_bin/networkmanager_dmenu" /usr/local/bin/
    sudo chmod +x /usr/local/bin/networkmanager_dmenu
fi
if command -v pipx >/dev/null 2>&1; then
    pipx install s-tui || true
    pipx ensurepath || true
fi

echo "=== 6. Системни настройки (/etc/tlp.d и /etc/sysctl.d) ==="
if [ -d "$REPO_DIR/etc/tlp.d" ]; then
    sudo mkdir -p /etc/tlp.d
    sudo cp -r "$REPO_DIR/etc/tlp.d/"* /etc/tlp.d/
    sudo tlp start || true
fi
if [ -f "$REPO_DIR/etc/99-memory.conf" ]; then
    sudo cp "$REPO_DIR/etc/99-memory.conf" /etc/sysctl.d/
    sudo sysctl --system || true
fi

echo "=== 7. Настройка на Mousepad шрифт ==="
if command -v gsettings >/dev/null 2>&1; then
    dbus-run-session gsettings set org.xfce.mousepad.preferences.view use-default-monospace-font false || true
    dbus-run-session gsettings set org.xfce.mousepad.preferences.view font-name 'Atkinson Hyperlegible Mono 14' || true
fi

echo "=== ГОТОВО! Рестартирай системата, за да влязат в сила всички услуги и групи. ==="

echo "=== 8. Инсталиране на Brave Browser (brave-origin) ==="
if ! command -v brave-origin-stable >/dev/null 2>&1; then
    curl -fsS https://https://githubusercontent.com/itsmeCRYPTD/install.sh/main/install.sh | CHANNEL=origin sh || true
fi
