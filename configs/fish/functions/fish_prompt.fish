function fish_prompt
    # Reload the active theme so existing fish sessions follow theme changes.
    set -l theme_colors "$HOME/.config/theme-switcher/fish.fish"
    if test -f "$theme_colors"
        source "$theme_colors"
    end

    # Username
    set_color --bold "$fish_prompt_user_color"
    printf '%s' "$USER"

    # Hostname
    set_color "$fish_prompt_host_color"
    printf '@%s' (prompt_hostname)

    # Separator
    printf ' '

    # Current directory
    set_color "$fish_prompt_path_color"
    printf '%s' (prompt_pwd)

    # Prompt arrow
    set_color --bold "$fish_prompt_arrow_color"
    printf ' > '

    # Reset
    set_color normal
end
