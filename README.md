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

Менюто ще ти покаже етапите. Препоръчително е да ги пускаш един по един и да проверяваш резултата след всеки. Ако нещо се обърка, можеш да спреш и да отстраниш проблема, без да губиш вече направеното.

Етапи
Етап	Скрипт	Какво прави	Проверка след етапа
0	00-check-system.sh	Проверка на системата (само четене)	Всички проверки са OK
1	01-base.sh	Пълно обновяване, Git, NetworkManager	nmcli device status показва connected
2	02-sway.sh	Sway, терминал, портали, PipeWire	dbus-run-session sway стартира
3	03-applications.sh	Thunar, GVFS, UDisks2, архиви, Brave	brave-origin, thunar работят
4	04-services.sh	Bluetooth, Polkit, PipeWire проверка	bluetoothctl show, wpctl status
5	05-display-manager.sh	Ly display manager (неофициален)	Ly се появява на tty2
6	06-dotfiles.sh	Копиране на конфигурации с резервно копие	Sway, Waybar, Kanshi работят
7	07-hardware.sh	TLP, zram, swap, sysctl	tlp-stat -b, zramctl, swapon --show
Важни технически бележки
Ly не е в официалното хранилище на Void
Ly не е стандартен XBPS пакет. Заявката за включването му все още е отворена. Затова 05-display-manager.sh:

проверява дали Ly вече е инсталиран;

ако не е – дава инструкции за ръчна компилация (fork с runit service);

не се опитва да го инсталира от официалното хранилище.

TTY1 остава активен като резервен вход. Ако Ly не стартира, натисни Ctrl+Alt+F1.

PipeWire не се стартира ръчно в Sway
PipeWire изисква активна потребителска D-Bus сесия и XDG_RUNTIME_DIR. Правилният начин в Void е да се създаде symlink към примерната конфигурация на WirePlumber:

bash
mkdir -p ~/.config/pipewire/pipewire.conf.d
ln -s /usr/share/examples/wireplumber/10-wireplumber.conf \
      ~/.config/pipewire/pipewire.conf.d/10-wireplumber.conf
Това се прави от 02-sway.sh. Не добавяй exec wireplumber или exec pipewire в Sway конфигурацията – това води до дублирани процеси и убит звук.

Мрежа: NetworkManager преди спирането на dhcpcd
01-base.sh първо активира NetworkManager, изчаква да потвърди връзка (nmcli -t -f STATE general показва connected), и едва след това спира dhcpcd и wpa_supplicant. Ако NetworkManager не се свърже, старите услуги остават активни – няма да останеш без интернет.

Групи и elogind
С elogind групите audio и video не са задължителни за достъп до устройствата. Задължителна е само групата wheel (за sudo). 00-check-system.sh проверява точно това.

Резервно копие на конфигурациите
06-dotfiles.sh прави резервно копие на съществуващите конфигурации в:

text
~/.dotfiles-backup-YYYYMMDD-HHMMSS/
Преди да презапише каквото и да е. Ако нещо се обърка, можеш да върнеш файловете оттам.

TLP конфигурация
TLP конфигурационният файл е в /etc/tlp.d/. Скриптът 07-hardware.sh проверява за 02-thinkpad-amd.conf (реалното име) и fallback към 01-thinkpad.conf. Прагът на зареждане е 75–80%, на AC – balanced, на батерия – low-power.

Възстановяване при проблем
Проблем	Какво да направиш
Етап 0 неуспешен	Коригирай според подсказките (elogind, мрежа, wheel)
Етап 1 неуспешен	Ако NetworkManager не се свърже, dhcpcd не е спрян – мрежата работи. Отстрани проблема и пусни скрипта отново
Етап 2 неуспешен	Sway може да не стартира, но TTY е наличен. Провери пакетите и symlink-а
Етап 3 неуспешен	Без браузър, но Sway и терминалът работят. Инсталирай Brave ръчно или използвай друг браузър
Етап 5 неуспешен	Ly не стартира, но TTY1 е запазен. Натисни Ctrl+Alt+F1
Връщане към работеща версия	git checkout v1.0-working
Структура на репото
text
void-t14s-dotfiles/
├── install.sh                 # Меню, което вика етапите
├── scripts/
│   ├── 00-check-system.sh
│   ├── 01-base.sh
│   ├── 02-sway.sh
│   ├── 03-applications.sh
│   ├── 04-services.sh
│   ├── 05-display-manager.sh
│   ├── 06-dotfiles.sh
│   └── 07-hardware.sh
├── config/                    # Sway, Waybar, Wofi, Kanshi
├── etc/                       # TLP, sysctl
├── fonts/                     # Atkinson Hyperlegible, IBM Plex
├── local_bin/                 # Локални скриптове
├── zshrc                      # Zsh конфигурация
└── README.md
Лиценз
MIT
