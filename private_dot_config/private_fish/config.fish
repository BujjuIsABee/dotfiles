# Show fastfetch
if status is-interactive
    fastfetch
end

# Yazi shell wrapper
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
end

# Keybinds
function fish_user_key_bindings
    fish_vi_key_bindings
    bind --mode insert \cy accept-autosuggestion
end

# Starship prompt
starship init fish | source

# Disable greeting
set fish_greeting
