#!/bin/bash

# 1. Установка yay (если вдруг ставим на чистый Arch)
if ! command -v yay &> /dev/null; then
    sudo pacman -S --needed base-devel git
    git clone aur.archlinux.org && cd yay && makepkg -si --noconfirm && cd .. && rm -rf yay
fi

# 2. Полное обновление и установка пакетов из списков
yay -Syu --noconfirm
yay -S --needed --noconfirm - < pkglist.txt
yay -S --needed --noconfirm - < aurlist.txt

# 3. Копирование твоих конфигов
mkdir -p ~/.config
cp -r config/* ~/.config/

# 4. Смена Shell на Fish (чтобы не пользоваться bash)
sudo chsh -s /usr/bin/fish $USER

# 5. Настройка путей Fish (для тех команд, что мы ставили)
# Используем bash-синтаксис, так как скрипт запускается через bash
fish -c 'fish_add_path ~/.local/bin ~/.npm-global/bin'

# 6. Доустановка Python-инструментов
pip install catt --break-system-packages --no-warn-script-location

echo '---------------------------------------------------'
echo 'ГОТОВО! Система полностью клонирована.'
echo 'Выйди из системы (Super+M) и зайди снова.'
echo 'Теперь у тебя будет Fish и твой Waybar.'
echo '---------------------------------------------------'