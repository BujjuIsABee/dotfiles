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

function upddots
    chezmoi diff --color=true --reverse | less -FXR
    while true
        read -P (echo -e "\e[1;34m::\e[39m Accept changes? [Y/n]: \e[0m") response
        switch (string lower $response)
            case '' y yes
                chezmoi re-add
                chezmoi push
                break
            case n no
                break
        end
    end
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
