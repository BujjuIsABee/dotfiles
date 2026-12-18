set fish_greeting
if status is-interactive
    fastfetch
end

# Keybinds
function fish_user_key_bindings
    fish_vi_key_bindings
    bind --mode insert \cy accept-autosuggestion
end

# Custom commands
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
end

function update
    read -P (echo -e "\e[1;34m::\e[0m \e[1mUpdate packages? [Y/n] \e[0m") response
    while true
        switch (string lower $response)
            case '' y yes
                paru
                break
            case n no
                break
        end
    end
    read -P (echo -e "\e[1;34m::\e[0m \e[1mUpdate Neovim plugins? [Y/n] \e[0m") response
    while true
        switch (string lower $response)
            case '' y yes
                nvim +"lua vim.pack.update()"
                break
            case n no
                break
        end
    end
    read -P (echo -e "\e[1;34m::\e[0m \e[1mUpdate dotfiles? [Y/n] \e[0m") response
    while true
        switch (string lower $response)
            case '' y yes
                chezmoi diff --reverse
                read -P (echo -e "\e[1;34m::\e[0m \e[1mAccept changes? [Y/n] \e[0m") response
                while true
                    switch (string lower $response)
                        case '' y yes
                            chezmoi re-add
                            chezmoi push
                            break
                        case n no
                            break
                    end
                end
                break
            case n no
                break
        end
    end
    read -P (echo -e "\e[1;34m::\e[0m \e[1mReboot? [Y/n] \e[0m") response
    while true
        switch (string lower $response)
            case '' y yes
                sudo reboot
                break
            case n no
                break
        end
    end
end

# Starship
starship init fish | source
