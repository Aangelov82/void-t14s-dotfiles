#!/bin/sh
# 00-check-system.sh — само проверка, без промени
# Проверява предпоставките за инсталация на Void + Sway dotfiles.

errors=0

# 1. Дистрибуция
if ! grep -q '^ID="void"' /etc/os-release 2>/dev/null; then
    echo "ГРЕШКА: Това не е Void Linux"
    errors=$((errors+1))
else
    echo "OK: Void Linux"
fi

if xbps-uhelper arch 2>/dev/null | grep -q 'musl'; then
    echo "ГРЕШКА: Това е musl версия (трябва glibc)"
    errors=$((errors+1))
else
    echo "OK: glibc"
fi

# 2. Потребител
if [ "$(id -u)" -eq 0 ]; then
    echo "ГРЕШКА: Не стартирай като root"
    errors=$((errors+1))
else
    echo "OK: не си root ($USER)"
fi

if ! id -nG "$USER" | grep -qw wheel; then
    echo "ГРЕШКА: Потребителят не е в група wheel (няма sudo права)"
    errors=$((errors+1))
else
    echo "OK: в група wheel"
fi

# 3. Услуги
for svc in dbus elogind; do
    if [ ! -d "/var/service/$svc" ]; then
        echo "ГРЕШКА: Услугата $svc не е активирана"
        errors=$((errors+1))
    else
        echo "OK: услуга $svc активна"
    fi
done

# 4. Мрежа
if ! ping -c 1 -W 3 voidlinux.org >/dev/null 2>&1; then
    echo "ГРЕШКА: Няма интернет връзка"
    errors=$((errors+1))
else
    echo "OK: интернет връзка"
fi

# 5. xbps
if ! command -v xbps-install >/dev/null 2>&1; then
    echo "ГРЕШКА: xbps-install не е наличен"
    errors=$((errors+1))
else
    echo "OK: xbps-install наличен"
fi

# 6. Git
if ! command -v git >/dev/null 2>&1; then
    echo "ГРЕШКА: git не е инсталиран"
    errors=$((errors+1))
else
    echo "OK: git наличен"
fi

echo ""
if [ "$errors" -eq 0 ]; then
    echo "Всички проверки са успешни."
    exit 0
else
    echo "Има $errors грешки. Отстрани ги преди да продължим."
    exit 1
fi
