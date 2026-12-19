function update
    while true
        read -P (echo -e "\e[1;34m::\e[39m Update packages? [Y/n] \e[0m") response
        switch (string lower $response)
            case '' y yes
                paru
                break
            case n no
                break
        end
    end
    while true
        read -P (echo -e "\e[1;34m::\e[39m Update Neovim plugins? [Y/n] \e[0m") response
        switch (string lower $response)
            case '' y yes
                nvim +"lua vim.pack.update()"
                break
            case n no
                break
        end
    end
    while true
        read -P (echo -e "\e[1;34m::\e[39m Update dotfiles? [Y/n] \e[0m") response
        switch (string lower $response)
            case '' y yes
                chezmoi diff --reverse
                while true
                    read -P (echo -e "\e[1;34m::\e[39m Accept changes? [Y/n] \e[0m") response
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
    while true
        read -P (echo -e "\e[1;34m::\e[39m Reboot? [Y/n] \e[0m") response
        switch (string lower $response)
            case '' y yes
                reboot
                break
            case n no
                break
        end
    end
end
