# MangoWM DDLC rice

My MangoWM desktop setup with Yuri, Natsuki, Sayori, and Monika themes. It includes MangoWM, Waybar, Rofi, Alacritty, Fish, Cava, Fastfetch, GTK settings, scripts, and wallpaper files.

## Rice Showcase
https://github.com/user-attachments/assets/97ae4d7b-25ad-4b96-a82e-8a87a7a13cf6

## Install

Run these commands in a terminal on the computer where you want to install the config:

```bash
git clone https://github.com/XNKARI/mangowm-ddlc-rice.git
cd mangowm-ddlc-rice
chmod +x install.sh
./install.sh
```

The installer backs up files it replaces to `~/.local/share/mangowm-config-backups/`, installs the wallpapers to `~/Pictures/Wallpapers/`, and adapts Mango's config to the home folder of the account running the installer. It does not install system packages or use `sudo`; it lists missing commands and packages when it finishes.

Reload Mango with **Super+R**, or log out and back in. The theme picker is **Super+Shift+T**, the app launcher is **Super+D**, and a terminal opens with **Super+Q**.

## Dependencies

The setup expects MangoWM, Waybar, a Wayland build of Rofi, Alacritty, Fish, Fastfetch, Cava, `awww` and `awww-daemon`, `grim`, `slurp`, `wl-copy`, `pavucontrol`, Python 3, GTK 4, PyGObject, and PyCairo. On Arch Linux, the GTK and Python packages are `gtk4`, `python-gobject`, and `python-cairo`.

The Lock tile needs a Wayland locker such as `gtklock`, `swaylock`, `waylock`, or `hyprlock`. The Waybar workspace module requires a build that supports `ext/workspaces`.

For a closer visual match, install JetBrainsMono Nerd Font, Courier Prime, Noto Sans, Breeze GTK, Breeze icons, and Breeze cursors.

## Notes

- The four bundled wallpapers are installed as `Yuri.png`, `Natsuki.png`, `Sayori.png`, and `Monika.png` under `~/Pictures/Wallpapers/`.
- The monitor rule is left commented out so Mango detects the display. Adjust the example `monitor_rule` in `~/.config/mango/config.conf` if needed.
- The Waybar power button opens the themed power menu with lock, shutdown, suspend, reboot, logout, and hibernate actions.
- The installer uses `$HOME` and substitutes the current account's home path in Mango's config; it does not depend on my username or home directory.
