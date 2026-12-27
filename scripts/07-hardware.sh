#!/bin/sh
# 07-hardware.sh — хардуерни настройки (TLP, zram, swap, sysctl)
# Идемпотентен: може да се пуска повторно без странични ефекти.
# ВНИМАНИЕ: Този скрипт е за НОВА инсталация. Не го пускай на работеща система.

set -e

echo "=== 07-hardware: хардуерни настройки ==="

# 1. TLP
echo "--- Инсталиране на TLP ---"
sudo xbps-install -S tlp
if [ ! -d /var/service/tlp ]; then
    echo "--- Активиране на tlp ---"
    sudo ln -s /etc/sv/tlp /var/service/
else
    echo "--- tlp вече е активен ---"
fi

# 2. TLP конфигурация
echo "--- Копиране на TLP конфигурацията ---"
sudo mkdir -p /etc/tlp.d
if [ -f etc/tlp.d/02-thinkpad-amd.conf ]; then
    sudo cp etc/tlp.d/02-thinkpad-amd.conf /etc/tlp.d/
    echo "Копирана: 02-thinkpad-amd.conf"
elif [ -f etc/tlp.d/01-thinkpad.conf ]; then
    sudo cp etc/tlp.d/01-thinkpad.conf /etc/tlp.d/
    echo "ПРЕДУПРЕЖДЕНИЕ: Използван е файл 01-thinkpad.conf"
else
    echo "ПРЕДУПРЕЖДЕНИЕ: TLP конфигурация не е намерена в etc/tlp.d/"
fi

# 3. sysctl настройки
echo "--- Копиране на sysctl настройките ---"
if [ -f etc/sysctl.d/99-memory.conf ]; then
    sudo mkdir -p /etc/sysctl.d
    sudo cp etc/sysctl.d/99-memory.conf /etc/sysctl.d/
    sudo sysctl --system
    echo "sysctl настройките са приложени"
else
    echo "ПРЕДУПРЕЖДЕНИЕ: etc/sysctl.d/99-memory.conf не е намерен"
fi

# 4. zram
echo "--- Активиране на zramen ---"
if [ ! -d /var/service/zramen ]; then
    sudo ln -s /etc/sv/zramen /var/service/
    echo "zramen е активиран"
else
    echo "zramen вече е активен"
fi

# 5. Swapfile (ако не съществува)
echo "--- Проверка на swapfile ---"
if [ ! -f /swapfile ]; then
    echo "Създаване на 4GB swapfile..."
    sudo fallocate -l 4G /swapfile
    sudo chmod 600 /swapfile
    sudo mkswap /swapfile
    sudo swapon /swapfile
    if ! grep -q '/swapfile' /etc/fstab; then
        echo '/swapfile none swap defaults,pri=10 0 0' | sudo tee -a /etc/fstab
    fi
    echo "swapfile е създаден"
else
    echo "swapfile вече съществува"
fi

echo ""
echo "=== 07-hardware завършен успешно ==="
echo "Провери: tlp-stat -b, zramctl, swapon --show"
