printf "#!/bin/bash

# 1. Клонируем репозиторий
echo 'Клонируем репозиторий My-Hyprland...'
git clone github.com /tmp/my_hypr
# ПЕРЕХОДИМ В ПАПКУ, ГДЕ ЛЕЖАТ ФАЙЛЫ (твоя специфика)
cd /tmp/my_hypr/my-dotfiles

# 2. Установка yay
if ! command -v yay &> /dev/null; then
    sudo pacman -S --needed base-devel git
    git clone aur.archlinux.org && cd yay && makepkg -si --noconfirm && cd .. && rm -rf yay
fi

# 3. Установка пакетов
yay -Syu --noconfirm
yay -S --needed --noconfirm - < pkglist.txt
yay -S --needed --noconfirm - < aurlist.txt

# 4. Копирование конфигов
mkdir -p ~/.config
cp -r config/* ~/.config/

# 5. Смена Shell на Fish
sudo chsh -s /usr/bin/fish \$USER

# 6. Настройка путей
fish -c 'fish_add_path ~/.local/bin ~/.npm-global/bin'
pip install catt --break-system-packages

echo '------------------------------------------------'
echo 'ГОТОВО! Все конфиги на месте.'
echo 'Перезагрузи Hyprland (Super+M).'
echo '------------------------------------------------'
" > ~/my-dotfiles/install.sh
