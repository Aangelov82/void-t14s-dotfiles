# Void Linux + Sway Dotfiles (ThinkPad T14s Gen 2 AMD)

A complete configuration and automated installation script for **Void Linux (glibc)** with **Sway (Wayland)**, optimized for the **Lenovo ThinkPad T14s Gen 2 (AMD Ryzen 5 PRO 5650U)**. It is designed to be easy on the eyes for those with astigmatism (featuring the One Dark color scheme and the Atkinson Hyperlegible font).

---

## 1. Setting up a fresh Void Linux installation

1. Install the base **Void Linux (glibc)** system from the Live ISO (during installation, select `dhcpcd` for network configuration to ensure internet access immediately after reboot).
2. After logging into the console for the first time, run:
```bash
sudo xbps-install -Sy git
git clone https://github.com/Aangelov82/void-t14s-dotfiles.git
cd void-t14s-dotfiles
./install.sh
```
3. Optional: Create a 4 GB `swapfile` (if one wasn't created during the initial installation):
```bash
sudo fallocate -l 4G /swapfile && sudo chmod 600 /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile
echo '/swapfile none swap defaults,pri=10 0 0' | sudo tee -a /etc/fstab
```
4. Reboot the system (`sudo reboot`) — you will be greeted by the **Ly** graphical login screen (featuring a *Matrix*-style animation).
5. Copy your wallpapers (`girl.jpeg`, `flower.jpg`) into `~/Pictures/Wallpapers/`. ---

## 2. What `./install.sh` does automatically

* **System Services (`runit`):** Enables `dbus`, `elogind`, `NetworkManager`, `bluetoothd`, `tlp`, `zramen`, and the `ly` display manager (while disabling `dhcpcd`/`wpa_supplicant`).
* **Video and Wayland:** Installs `mesa-dri` and `mesa-vaapi` (hardware video acceleration for AMD Radeon), `sway`, `waybar`, `wofi`, `mako`, `swaylock`, `swayidle`, `kanshi` (profiles for laptops and docking stations), `autotiling`, and `xdg-desktop-portal-wlr`.
* **Browser (`brave-origin-stable`):** Installed automatically via the installation script from `itsmeCRYPTD/install.sh` (`CHANNEL=origin`) into `/opt/brave.com`; launched using `Mod4 + o`.
* **File Manager and Peripherals:** Includes `thunar` with `gvfs` and `gvfs-mtp` (for Android phones), `udisks2` (for automatic mounting of flash drives), `file-roller` + `7zip` (for `.zip`/`.rar` archives), and `blueman` (for Bluetooth mice/headphones).
* **Networking:** Copies `networkmanager_dmenu` to `/usr/local/bin/` (accessible via a left-click in Waybar; a right-click opens `nm-connection-editor`). * **Terminal and Fonts (for astigmatism):** Installs `kitty`, `zsh` + plugins, `Atkinson Hyperlegible Mono` (14pt Regular), and `IBM Plex`.
* **Hardware (ThinkPad T14s Gen 2):**
* **TLP (`/etc/tlp.d/01-thinkpad.conf`):** Battery charging threshold set between **75% and 80%**; when plugged in: `balanced` mode + `CPU_BOOST=1`; on battery: `low-power` mode + `CPU_BOOST=0` (prevents noise and overheating). 
* **Memory (`/etc/sysctl.d/99-memory.conf`):** `vm.swappiness=100`, `vm.vfs_cache_pressure=50`, `vm.page-cluster=0`.

---

## 3. Daily Commands (Zsh Aliases)

| Command | Action |
| :--- | :--- |
| `update` | Updates the system (`sudo xbps-install -Su`). Running this once every 1–2 weeks is sufficient. |
| `install <package>` | Installs a new package from the repositories. |
| `search <term>` | Searches for a package in the repositories. |
| `remove <package>` | Removes a package and its unnecessary dependencies. |
| `clean` | Cleans up old cache and old kernels (**run only after a reboot following a kernel update!**). |

### Manual Power Profiles (TLP)
* `sudo tlp performance` — sets the processor to maximum performance. * `sudo tlp balanced` — balanced mode (default when on AC power).
* `sudo tlp power-saver` — maximum battery saving and quiet operation.

---

## 4. Updating this repository when changes are made

```bash
cp -r ~/.config/sway ~/void-t14s-dotfiles/config/
cd ~/void-t14s-dotfiles
git add .
git commit -m "Update config"
git push
```