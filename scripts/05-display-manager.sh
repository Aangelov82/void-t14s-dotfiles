#!/bin/sh
# 05-display-manager.sh — display manager (Ly)
# Идемпотентен: може да се пуска повторно без странични ефекти.
# ВНИМАНИЕ: Този скрипт е за НОВА инсталация. Не го пускай на работеща система.
# Ly НЕ е в официалното хранилище на Void. Инсталира се ръчно.

set -e

echo "=== 05-display-manager: Ly display manager ==="

# 1. Проверка дали Ly вече е инсталиран
if command -v ly >/dev/null 2>&1; then
    echo "--- Ly вече е инсталиран: $(which ly) ---"
else
    echo "--- Ly не е инсталиран ---"
    echo "Ly не е в официалното хранилище на Void."
    echo "Инсталирай го ръчно по един от следните начини:"
    echo ""
    echo "1. Компилация от източник (fork с runit service):"
    echo "   git clone https://github.com/cylgom/ly.git"
    echo "   cd ly && make github && make && sudo make install"
    echo ""
    echo "2. Или използвай алтернатива:"
    echo "   - tty login (по подразбиране)"
    echo "   - greetd + tuigreet"
    echo ""
    echo "След инсталация пусни скрипта отново."
    exit 1
fi

# 2. Активиране на runit услугата
echo "--- Проверка на runit услугата за Ly ---"
if [ -d /etc/sv/ly ]; then
    if [ ! -d /var/service/ly ]; then
        echo "--- Активиране на услугата ly ---"
        sudo ln -s /etc/sv/ly /var/service/
    else
        echo "--- Услугата ly вече е активна ---"
    fi
else
    echo "ПРЕДУПРЕЖДЕНИЕ: /etc/sv/ly не съществува."
    echo "Провери дали Ly е инсталиран правилно."
    exit 1
fi

# 3. Деактивиране на agetty-tty2 (Ly поема tty2)
echo "--- Проверка на agetty-tty2 ---"
if [ -d /var/service/agetty-tty2 ]; then
    echo "--- Деактивиране на agetty-tty2 (Ly поема tty2) ---"
    sudo rm /var/service/agetty-tty2
else
    echo "--- agetty-tty2 вече не е активен ---"
fi

# 4. Запазване на TTY1 като резервен вход
echo "--- Проверка на agetty-tty1 (резервен вход) ---"
if [ ! -d /var/service/agetty-tty1 ]; then
    echo "ПРЕДУПРЕЖДЕНИЕ: agetty-tty1 не е активен!"
    echo "Препоръчва се да го активираш като резервен вход:"
    echo "  sudo ln -s /etc/sv/agetty-tty1 /var/service/"
else
    echo "OK: agetty-tty1 е активен (резервен вход)"
fi

echo ""
echo "=== 05-display-manager завършен успешно ==="
echo ""
echo "След рестарт Ly трябва да се появи на tty2."
echo "При проблем: Ctrl+Alt+F1 за TTY1 вход."
