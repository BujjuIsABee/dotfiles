# Commands
alias l "ls -la --group-directories-first"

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

# Greeting
function fish_greeting
    fastfetch
end

# Prompt
starship init fish | source
