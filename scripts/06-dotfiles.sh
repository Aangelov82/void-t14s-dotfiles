#!/bin/sh
# 06-dotfiles.sh — копиране на dotfiles и хардуерни настройки
# Идемпотентен: може да се пуска повторно без странични ефекти.
# ВНИМАНИЕ: Този скрипт е за НОВА инсталация. Не го пускай на работеща система.

set -e

BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "=== 06-dotfiles: копиране на конфигурации ==="

# 1. Резервно копие на съществуващите конфигурации
echo "--- Резервно копие на съществуващите конфигурации ---"
for dir in sway waybar wofi kanshi; do
    if [ -d "$HOME/.config/$dir" ]; then
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
        echo "Резервно копие: $dir"
    fi
done

# 2. Копиране на Sway конфигурацията
echo "--- Копиране на Sway конфигурацията ---"
if [ -d config/sway ]; then
    mkdir -p "$HOME/.config/sway"
    cp -r config/sway/* "$HOME/.config/sway/"
else
    echo "ПРЕДУПРЕЖДЕНИЕ: config/sway не съществува в репото"
fi

# 3. Копиране на Waybar, Wofi, Kanshi
echo "--- Копиране на Waybar, Wofi, Kanshi ---"
for dir in waybar wofi kanshi; do
    if [ -d "config/$dir" ]; then
        mkdir -p "$HOME/.config/$dir"
        cp -r "config/$dir"/* "$HOME/.config/$dir/"
    else
        echo "ПРЕДУПРЕЖДЕНИЕ: config/$dir не съществува в репото"
    fi
done

# 4. Копиране на шрифтовете
echo "--- Копиране на шрифтовете ---"
if [ -d fonts ]; then
    mkdir -p "$HOME/.local/share/fonts"
    cp -r fonts/* "$HOME/.local/share/fonts/"
    fc-cache -fv
else
    echo "ПРЕДУПРЕЖДЕНИЕ: fonts/ не съществува в репото"
fi

# 5. Копиране на Zsh конфигурацията
echo "--- Копиране на Zsh конфигурацията ---"
if [ -f zshrc ]; then
    if [ -f "$HOME/.zshrc" ]; then
        cp "$HOME/.zshrc" "$BACKUP_DIR/zshrc.backup"
    fi
    cp zshrc "$HOME/.zshrc"
else
    echo "ПРЕДУПРЕЖДЕНИЕ: zshrc не съществува в репото"
fi

# 6. Копиране на local_bin
echo "--- Копиране на local_bin ---"
if [ -d local_bin ]; then
    mkdir -p "$HOME/.local/bin"
    cp -r local_bin/* "$HOME/.local/bin/"
    chmod +x "$HOME/.local/bin/"* 2>/dev/null || true
else
    echo "ПРЕДУПРЕЖДЕНИЕ: local_bin/ не съществува в репото"
fi

echo ""
echo "=== 06-dotfiles завършен успешно ==="
echo "Резервното копие е в: $BACKUP_DIR"
echo "Провери: sway, waybar, wofi, kanshi, zsh"
