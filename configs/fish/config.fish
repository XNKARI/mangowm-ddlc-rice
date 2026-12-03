if status is-interactive
    if test -f ~/.config/theme-switcher/fish.fish
        source ~/.config/theme-switcher/fish.fish
    end

    # Commands to run in interactive sessions can go here
    fastfetch
end
