#!/bin/sh
# 04-services.sh — услуги на работната среда
# Идемпотентен: може да се пуска повторно без странични ефекти.
# ВНИМАНИЕ: Този скрипт е за НОВА инсталация. Не го пускай на работеща система.

set -e

echo "=== 04-services: услуги на работната среда ==="

# 1. Bluetooth
echo "--- Инсталиране на Bluetooth ---"
sudo xbps-install -S blueman
if [ ! -d /var/service/bluetoothd ]; then
    echo "--- Активиране на bluetoothd ---"
    sudo ln -s /etc/sv/bluetoothd /var/service/
else
    echo "--- bluetoothd вече е активен ---"
fi

# 2. Polkit
echo "--- Инсталиране на Polkit ---"
sudo xbps-install -S polkit polkit-gnome
if [ ! -d /var/service/polkitd ]; then
    echo "--- Активиране на polkitd ---"
    sudo ln -s /etc/sv/polkitd /var/service/
else
    echo "--- polkitd вече е активен ---"
fi

# 3. Проверка на PipeWire
echo "--- Проверка на PipeWire ---"
if wpctl status >/dev/null 2>&1; then
    echo "OK: PipeWire работи нормално"
else
    echo "ПРЕДУПРЕЖДЕНИЕ: PipeWire може да не работи"
    echo "Провери дали symlink-ът съществува и дали D-Bus сесията е активна"
fi

echo ""
echo "=== 04-services завършен успешно ==="
echo "Провери: bluetoothctl show, wpctl status"
