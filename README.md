# Void Linux + Sway Dotfiles (ThinkPad T14s Gen 2 AMD)

Пълна конфигурация и автоматичен инсталационен скрипт за **Void Linux (glibc)** с **Sway (Wayland)**, оптимизирана за **Lenovo ThinkPad T14s Gen 2 (AMD Ryzen 5 PRO 5650U)** и щадяща очите при астигматизъм (цветова схема One Dark и шрифт Atkinson Hyperlegible).

---

## 1. Възстановяване при нова чиста инсталация на Void Linux

1. Инсталирай базовия **Void Linux (glibc)** от Live ISO (при инсталацията избери `network` да се конфигурира с `dhcpcd`, за да имаш интернет веднага след рестарт).
2. След първото влизане в конзолата изпълни:
```bash
sudo xbps-install -Sy git
git clone https://github.com
cd void-t14s-dotfiles
./install.sh
```
3. По желание: създай 4 GB `swapfile` (ако не е направен при инсталацията):
```bash
sudo fallocate -l 4G /swapfile && sudo chmod 600 /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile
echo '/swapfile none swap defaults,pri=10 0 0' | sudo tee -a /etc/fstab
```
4. Рестартирай системата (`sudo reboot`) — ще те посрещне графичният вход **Ly** (с анимацията на Матрицата).
5. Копирай тапетите си (`girl.jpeg`, `flower.jpg`) в `~/Pictures/Wallpapers/`.

---

## 2. Какво прави `./install.sh` автоматично

* **Системни услуги (`runit`):** Активира `dbus`, `elogind`, `NetworkManager`, `bluetoothd`, `tlp`, `zramen` и дисплей мениджъра `ly` (и спира `dhcpcd`/`wpa_supplicant`).
* **Видео и Wayland:** Инсталира `mesa-dri` и `mesa-vaapi` (хардуерно видео ускорение за AMD Radeon), `sway`, `waybar`, `wofi`, `mako`, `swaylock`, `swayidle`, `kanshi` (профили за лаптоп и докинг станция), `autotiling` и `xdg-desktop-portal-wlr`.
* **Файлов мениджър и периферия:** `thunar` с `gvfs`, `gvfs-mtp` (за Android телефони), `udisks2` (за автоматично монтиране на флашки), `file-roller` + `7zip` (за `.zip`/`.rar` архиви) и `blueman` (за Bluetooth мишка/слушалки).
* **Мрежа:** Копира `networkmanager_dmenu` в `/usr/local/bin/` (отваря се с ляв клик в Waybar; десен клик отваря `nm-connection-editor`).
* **Терминал и Шрифтове (за астигматизъм):** Инсталира `kitty`, `zsh` + плъгини, `Atkinson Hyperlegible Mono` (14pt Regular) и `IBM Plex`.
* **Хардуер (ThinkPad T14s Gen 2):**
  * **TLP (`/etc/tlp.d/01-thinkpad.conf`):** Зареждане на батерията между **75% и 80%**; на зарядно `balanced` + `CPU_BOOST=1`; на батерия `low-power` + `CPU_BOOST=0` (без шум и греене).
  * **Памет (`/etc/sysctl.d/99-memory.conf`):** `vm.swappiness=100`, `vm.vfs_cache_pressure=50`, `vm.page-cluster=0`.

---

## 3. Браузър (`brave-origin-stable`) — инсталация от GitHub

В `sway/config` клавишът `Mod4 + o` стартира `brave-origin-stable`. Инсталира се директно от официалния Linux `.zip` / `.tar.xz` архив на `brave-origin` в GitHub Releases:
1. Изтегли последния Linux x64 архив (`brave-origin-linux-amd64.zip` или `.tar.xz`).
2. Разархивирай го в `/opt/brave-origin`:
   ```bash
   sudo mkdir -p /opt/brave-origin
   sudo unzip brave-origin-linux-amd64.zip -d /opt/brave-origin
   sudo ln -sf /opt/brave-origin/brave /usr/local/bin/brave-origin-stable
   ```
   *(Увери се, че стартираш Brave с флаг `--ozone-platform-hint=auto` или `wayland` за нативен Wayland режим).*

---

## 4. Ежедневни команди (Zsh псевдоними)

| Команда | Действие |
| :--- | :--- |
| `update` | Обновява системата (`sudo xbps-install -Su`). Достатъчно е веднъж на 1–2 седмици. |
| `install <пакет>` | Инсталира нов пакет от хранилищата. |
| `search <дума>` | Търси пакет в хранилищата. |
| `remove <пакет>` | Премахва пакет и ненужните зависимости. |
| `clean` | Чисти стария кеш и старите ядра (**пускай само след рестарт при ъпдейт на ядрото!**). |

### Ръчни профили за захранване (TLP)
* `sudo tlp performance` — максимална мощност на процесора.
* `sudo tlp balanced` — балансиран режим (по подразбиране на зарядно).
* `sudo tlp power-saver` — максимално пестене на батерия и тишина.

---

## 5. Обновяване на това хранилище при промяна

```bash
cp -r ~/.config/sway ~/void-t14s-dotfiles/config/
cd ~/void-t14s-dotfiles
git add .
git commit -m "Update config"
git push
```
