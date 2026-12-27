#!/bin/sh
# 02-sway.sh — минимална Sway среда
# Идемпотентен: може да се пуска повторно без странични ефекти.

set -e

echo "=== 02-sway: минимална Sway среда ==="

# 1. Sway и основни инструменти
echo "--- Инсталиране на Sway и основни инструменти ---"
sudo xbps-install -S sway foot wofi waybar mako swaylock swayidle

# 2. XWayland и графични драйвери
echo "--- Инсталиране на XWayland и Mesa драйвери ---"
sudo xbps-install -S xorg-server-xwayland mesa-dri mesa-vaapi

# 3. Портали
echo "--- Инсталиране на портали ---"
sudo xbps-install -S xdg-desktop-portal xdg-desktop-portal-wlr

# 4. PipeWire и WirePlumber
echo "--- Инсталиране на PipeWire и WirePlumber ---"
sudo xbps-install -S pipewire wireplumber

# 5. Symlink за WirePlumber (НЕ exec в Sway конфига!)
echo "--- Конфигуриране на WirePlumber symlink ---"
mkdir -p "$HOME/.config/pipewire/pipewire.conf.d"
if [ ! -L "$HOME/.config/pipewire/pipewire.conf.d/10-wireplumber.conf" ]; then
    ln -s /usr/share/examples/wireplumber/10-wireplumber.conf \
          "$HOME/.config/pipewire/pipewire.conf.d/10-wireplumber.conf"
    echo "Създаден е symlink за WirePlumber"
else
    echo "Symlink за WirePlumber вече съществува"
fi

# 6. Проверка на инсталацията
echo "--- Проверка на инсталацията ---"
for cmd in sway foot wofi waybar mako; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "OK: $cmd е наличен"
    else
        echo "ГРЕШКА: $cmd не е наличен"
        exit 1
    fi
done

echo ""
echo "=== 02-sway завършен успешно ==="
echo ""
echo "Следваща стъпка:"
echo "1. Излез от текущата графична среда (ако има такава)"
echo "2. Влез в TTY (Ctrl+Alt+F2)"
echo "3. Стартирай ръчно: sway"
echo "4. Провери: отваря ли се терминал foot, има ли звук (wpctl status)"
