if status is-interactive
    fastfetch
end

# Keybinds
function fish_user_key_bindings
    fish_vi_key_bindings
    bind --mode insert \cy accept-autosuggestion
end

# Disable greeting
set fish_greeting

# Starship prompt
starship init fish | source
