#!/usr/bin/env bash
set -Eeuo pipefail

PACKAGE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_HOME="${HOME:?HOME is not set}"
BACKUP_ROOT=""
TEMP_CONFIG="$(mktemp)"
trap 'rm -f -- "$TEMP_CONFIG"' EXIT

escape_sed_replacement() {
    local value="$1"
    value="${value//\\/\\\\}"
    value="${value//&/\\&}"
    value="${value//|/\\|}"
    printf '%s' "$value"
}

backup_if_present() {
    local relative_path="$1"
    local target="$TARGET_HOME/$relative_path"
    [[ -e "$target" || -L "$target" ]] || return 0

    if [[ -z "$BACKUP_ROOT" ]]; then
        local backup_parent="$TARGET_HOME/.local/share/mangowm-config-backups"
        mkdir -p -- "$backup_parent"
        BACKUP_ROOT="$(mktemp -d "$backup_parent/backup-$(date +%Y%m%d-%H%M%S)-XXXXXX")"
    fi

    local backup_path="$BACKUP_ROOT/$relative_path"
    mkdir -p -- "$(dirname -- "$backup_path")"
    mv -- "$target" "$backup_path"
}

install_file() {
    local source_path="$1"
    local relative_path="$2"
    local target="$TARGET_HOME/$relative_path"
    backup_if_present "$relative_path"
    mkdir -p -- "$(dirname -- "$target")"
    cp -a -- "$source_path" "$target"
}

install_tree() {
    local source_path="$1"
    local relative_path="$2"
    local target="$TARGET_HOME/$relative_path"
    backup_if_present "$relative_path"
    mkdir -p -- "$(dirname -- "$target")"
    mkdir -p -- "$target"
    cp -a -- "$source_path/." "$target/"
}

CONFIGS="$PACKAGE_DIR/configs"

# Install MangoWM and the matching Waybar, Rofi, Cava, and GTK settings.
install_tree "$CONFIGS/waybar" .config/waybar
install_tree "$CONFIGS/rofi" .config/rofi
install_tree "$CONFIGS/cava" .config/cava
install_tree "$CONFIGS/theme-switcher" .config/theme-switcher
install_tree "$CONFIGS/gtk-3.0" .config/gtk-3.0
install_tree "$CONFIGS/gtk-4.0" .config/gtk-4.0
install_file "$CONFIGS/alacritty/alacritty.toml" .config/alacritty/alacritty.toml
install_file "$CONFIGS/fastfetch/config.jsonc" .config/fastfetch/config.jsonc
install_file "$CONFIGS/fish/config.fish" .config/fish/config.fish
install_file "$CONFIGS/fish/functions/fish_prompt.fish" .config/fish/functions/fish_prompt.fish
install_file "$PACKAGE_DIR/scripts/theme-switcher" .local/bin/theme-switcher
install_file "$PACKAGE_DIR/scripts/power-menu" .local/bin/power-menu
install_file "$PACKAGE_DIR/gtkrc-2.0" .gtkrc-2.0

# The bundled theme switcher expects these four names under ~/Pictures/Wallpapers.
mkdir -p "$TARGET_HOME/Pictures/Wallpapers"
for wallpaper in Yuri.png Natsuki.png Sayori.png Monika.png; do
    install_file "$PACKAGE_DIR/assets/wallpapers/$wallpaper" "Pictures/Wallpapers/$wallpaper"
done

# Replace the source machine's home path in the Mango config with this user's.
home_for_sed="$(escape_sed_replacement "$TARGET_HOME")"
sed "s|@HOME@|$home_for_sed|g" \
    "$CONFIGS/mango/config.conf.in" > "$TEMP_CONFIG"
install_file "$TEMP_CONFIG" .config/mango/config.conf
chmod +x "$TARGET_HOME/.local/bin/theme-switcher"
chmod +x "$TARGET_HOME/.local/bin/power-menu"

printf '\nMangoWM config installed.\n'
if [[ -n "$BACKUP_ROOT" ]]; then
    printf 'Previous files are backed up in: %s\n' "$BACKUP_ROOT"
fi
printf 'Reload MangoWM with Super+R, or log out and back in.\n'

required_commands=(mango mmsg waybar rofi alacritty fish fastfetch cava awww awww-daemon grim slurp wl-copy pavucontrol systemctl python3)
missing_commands=()
for command_name in "${required_commands[@]}"; do
    command -v "$command_name" >/dev/null 2>&1 || missing_commands+=("$command_name")
done
if ((${#missing_commands[@]})); then
    printf '\nSome commands are missing; install them before using every part of this setup:\n'
    printf '  %s\n' "${missing_commands[@]}"
fi

if command -v python3 >/dev/null 2>&1 && ! python3 -c 'import gi, cairo; gi.require_version("Gtk", "4.0")' >/dev/null 2>&1; then
    printf '\nThe animated power menu also needs PyGObject, GTK 4, and PyCairo (Arch packages: gtk4 python-gobject python-cairo).\n'
fi

if ! command -v gtklock >/dev/null 2>&1 && ! command -v swaylock >/dev/null 2>&1 \
    && ! command -v waylock >/dev/null 2>&1 && ! command -v hyprlock >/dev/null 2>&1; then
    printf 'Optional: install gtklock, swaylock, waylock, or hyprlock to enable the Lock tile.\n'
fi

printf '\nFonts for the closest match: JetBrainsMono Nerd Font, Courier Prime, and Noto Sans.\n'
printf 'GTK apps also use the Breeze theme, Breeze icons, and Breeze cursors.\n'
