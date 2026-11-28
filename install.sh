# update + install programs
sudo pacman -Syu
sudo pacman -S yay

echo "Installing Utilities"
sudo pacman -S git gnome-disk-utility unzip neofetch zsh base-devel cmake python python-pip python-virtualenv dotnet-sdk blueman htop yt-dlp

echo "Installing Applications"
sudo pacman -S steam discord cmus redshift wezterm vi vim neovim qbittorrent pinta obs-studio gimp zathura firefox
yay -S vinicae apple-music-bin

echo "Installing Themes"
sudo pacman -S gnome-themes-extra ly tela-circle-icon-theme-all starship
yay -S gtk-engine-murrine

git clone https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme.git ~/Downloads/themes/Tokyonight-GTK-Theme
sh ~/Downloads/themes/Tokyonight-GTK-Theme/themes/install.sh --theme all

git clone https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme.git ~/Downloads/themes/Everforest-GTK-Theme
sh ~/Downloads/themes/Everforest-GTK-Theme/themes/install.sh --theme all

echo "Copying Config and Desktop Files"
# add .desktop files
mkdir ~/.local/share/applications
cp desktop/aseprite.desktop ~/.local/share/applications/
cp desktop/godot4_1.desktop ~/.local/share/applications/
cp desktop/godot4_3.desktop ~/.local/share/applications/

# copy .config files
cp config/wezterm.lua ~/.wezterm.lua
cp scripts/theme_toggle.sh ~/theme_toggle.sh
cp config/dircolors ~/.dircolors
cp config/zshrc ~/.zshrc
