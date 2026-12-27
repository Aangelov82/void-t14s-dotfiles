#!/bin/sh
# install.sh — главно меню за инсталация на Void + Sway dotfiles
# Извиква скриптовете в scripts/ поетапно.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS="$SCRIPT_DIR/scripts"

show_menu() {
    echo ""
    echo "=== Void T14s Recovery Sequence ==="
    echo ""
    echo "  0) 00-check-system.sh   — проверка на системата"
    echo "  1) 01-base.sh           — базова система и мрежа"
    echo "  2) 02-sway.sh           — минимална Sway среда"
    echo "  3) 03-applications.sh   — браузър и инструменти"
    echo "  4) 04-services.sh       — услуги (Bluetooth, Polkit)"
    echo "  5) 05-display-manager.sh — Ly display manager"
    echo "  6) 06-dotfiles.sh       — копиране на конфигурации"
    echo "  7) 07-hardware.sh       — TLP, zram, swap, sysctl"
    echo "  q) Изход"
    echo ""
    printf "Избери етап [0-7/q]: "
}

run_stage() {
    stage="$1"
    script="$2"
    echo ""
    echo ">>> Стартиране на $script ..."
    if [ -x "$SCRIPTS/$script" ]; then
        "$SCRIPTS/$script"
        echo ">>> $script завършен успешно"
    else
        echo "ГРЕШКА: $SCRIPTS/$script не е изпълним или не съществува"
        exit 1
    fi
}

while true; do
    show_menu
    read -r choice
    case "$choice" in
        0) run_stage 0 "00-check-system.sh" ;;
        1) run_stage 1 "01-base.sh" ;;
        2) run_stage 2 "02-sway.sh" ;;
        3) run_stage 3 "03-applications.sh" ;;
        4) run_stage 4 "04-services.sh" ;;
        5) run_stage 5 "05-display-manager.sh" ;;
        6) run_stage 6 "06-dotfiles.sh" ;;
        7) run_stage 7 "07-hardware.sh" ;;
        q|Q) echo "Изход."; exit 0 ;;
        *) echo "Невалиден избор. Опитай отново." ;;
    esac
done
