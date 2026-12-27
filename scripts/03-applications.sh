#!/bin/sh
# 03-applications.sh — браузър и инструменти за възстановяване
# Идемпотентен: може да се пуска повторно без странични ефекти.
# ВНИМАНИЕ: Този скрипт е за НОВА инсталация. Не го пускай на работеща система.

set -e

echo "=== 03-applications: браузър и инструменти за възстановяване ==="

# 1. Файлов мениджър и инструменти за USB
echo "--- Инсталиране на Thunar, GVFS, UDisks2 ---"
sudo xbps-install -S thunar thunar-volman thunar-archive-plugin gvfs gvfs-mtp udisks2

# 2. Инструменти за архиви
echo "--- Инсталиране на архиватори ---"
sudo xbps-install -S file-roller 7zip

# 3. Brave Origin
echo "--- Инсталиране на Brave Origin ---"
if command -v brave-origin >/dev/null 2>&1; then
    echo "Brave Origin вече е инсталиран"
else
    echo "Brave Origin не е инсталиран."
    echo "Инсталирай го ръчно от официалния източник:"
    echo "  https://github.com/greenm01/brave-origin-launcher"
    echo "Или използвай Flatpak: flatpak install flathub com.brave.Browser"
    echo "След инсталация провери с: brave-origin --version"
fi

echo ""
echo "=== 03-applications завършен успешно ==="
echo "Провери: brave-origin, thunar, file-roller"
