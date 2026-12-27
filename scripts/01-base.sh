#!/bin/sh
# 01-base.sh — базова система и мрежа
# Идемпотентен: може да се пуска повторно без странични ефекти.

set -e

echo "=== 01-base: базова система и мрежа ==="

# 1. Пълно обновяване
echo "--- Пълно обновяване на системата ---"
sudo xbps-install -Su

# 2. Git (ако липсва)
if ! command -v git >/dev/null 2>&1; then
    echo "--- Инсталиране на git ---"
    sudo xbps-install -S git
else
    echo "--- git вече е инсталиран ---"
fi

# 3. NetworkManager
if ! command -v nmcli >/dev/null 2>&1; then
    echo "--- Инсталиране на NetworkManager ---"
    sudo xbps-install -S NetworkManager
else
    echo "--- NetworkManager вече е инсталиран ---"
fi

# 4. Активиране на услугата NetworkManager
if [ ! -d /var/service/NetworkManager ]; then
    echo "--- Активиране на услугата NetworkManager ---"
    sudo ln -s /etc/sv/NetworkManager /var/service/
else
    echo "--- Услугата NetworkManager вече е активна ---"
fi

# 5. Изчакване NetworkManager да поеме връзката
echo "--- Изчакване NetworkManager да се свърже (до 15 сек) ---"
connected=0
for i in 1 2 3 4 5; do
    sleep 3
    if nmcli -t -f STATE general 2>/dev/null | grep -q 'connected'; then
        connected=1
        break
    fi
    echo "  опит $i/5 — още не е свързан..."
done

if [ "$connected" -eq 0 ]; then
    echo ""
    echo "ПРЕДУПРЕЖДЕНИЕ: NetworkManager не е поел връзката."
    echo "Няма да спра dhcpcd/wpa_supplicant, за да не останеш без интернет."
    echo "Провери ръчно с: nmcli device status"
    echo "След като се свърже, пусни скрипта отново."
    exit 1
fi

echo "--- NetworkManager е свързан успешно ---"

# 6. Спиране на старите мрежови услуги (само след успешна проверка)
for old in dhcpcd wpa_supplicant; do
    if [ -d "/var/service/$old" ]; then
        echo "--- Спиране на старата услуга: $old ---"
        sudo rm "/var/service/$old"
    else
        echo "--- $old вече не е активна ---"
    fi
done

echo ""
echo "=== 01-base завършен успешно ==="
echo "Провери: nmcli device status  и  ping -c1 voidlinux.org"
