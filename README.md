# Void Linux + Sway Dotfiles (ThinkPad T14s Gen 2 AMD)

Конфигурация и поетапен инсталатор за **Void Linux (glibc)** с **Sway (Wayland)**, оптимизиран за **Lenovo ThinkPad T14s Gen 2 (AMD Ryzen 5 PRO 5650U)**.

Целта на това репо е да служи като **план за възстановяване** – при бъдеща чиста инсталация на Void Linux да можеш да стигнеш до работеща Sway среда стъпка по стъпка, без да рискуваш да останеш без графичен интерфейс или интернет.

---

## Предпоставки

Преди да стартираш инсталатора, увери се, че:

- **Void Linux (glibc)** е инсталиран от официалния Live ISO
- Потребителят е в групата `wheel` и има `sudo` права
- Има **интернет връзка** (чрез `dhcpcd` или `NetworkManager`)
- Услугите `dbus` и `elogind` са активни
- `git` е инсталиран

Ако не си сигурен дали всичко е налице, пусни първо `scripts/00-check-system.sh` – той само проверява, без да променя нищо.

---

## Бърз старт

```bash
git clone https://github.com/Aangelov82/void-t14s-dotfiles.git
cd void-t14s-dotfiles
./install.sh
