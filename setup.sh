#! /bin/bash

echo "Welcome to the Internal Penetration Testing Setup Script!"
echo "Setting up the terminal..."

# Setup the terminal
export TERM=xterm-256color

echo "Terminal set to xterm-256color"

# Check for default shell
$terminal = $SHELL
echo "Setting default shell to zsh..."
if [ $terminal = "zsh" ]; then
    echo "Terminal is already set to zsh"
else
    sudo apt install zsh
    chsh -s /bin/zsh
    echo "Default shell set to zsh"
fi

echo "Setting up the zshrc file..."
# Check if the zshrc file exists
if [ -f .zshrc ]; then
    echo "Zshrc file exists"
else
    echo "Zshrc file does not exist. Please install it from the GitHub repository and try again."
    exit 1
fi

# Backup the zshrc file
cp ~/.zshrc ~/.zshrc.backup
echo "Backed up old zshrc file to ~/.zshrc.backup"

mv ./.zshrc ~/.zshrc

mkdir ~/Desktop/Tools

# Install zsh-autocomplete
git clone --depth 1 -- https://github.com/marlonrichert/zsh-autocomplete.git
echo "Installed zsh-autocomplete"
# Move zsh-autocomplete to ~/.zsh-autocomplete
mv zsh-autocomplete ~/.zsh-autocomplete
echo "Moved zsh-autocomplete to ~/.zsh-autocomplete"

# Install zsh-autosuggestions
git clone --depth 1 -- https://github.com/zsh-users/zsh-autosuggestions.git
echo "Installed zsh-autosuggestions"
# Move zsh-autosuggestions to ~/.zsh-autosuggestions
mv zsh-autosuggestions ~/.zsh-autosuggestions
echo "Moved zsh-autosuggestions to ~/.zsh-autosuggestions"

# Install zsh-syntax-highlighting
git clone --depth 1 -- https://github.com/zsh-users/zsh-syntax-highlighting.git
echo "Installed zsh-syntax-highlighting"
# Move zsh-syntax-highlighting to ~/.zsh-syntax-highlighting
mv zsh-syntax-highlighting ~/.zsh-syntax-highlighting
echo "Moved zsh-syntax-highlighting to ~/.zsh-syntax-highlighting"

echo "Zshrc file set up"

# Set up tmux
echo "Setting up tmux..."
sudo apt install tmux
echo "Tmux installed"

# Back up existing tmux config
if [ -f ~/.tmux.conf ]; then
    cp ~/.tmux.conf ~/.tmux.conf.backup
    echo "Backed up existing tmux config to ~/.tmux.conf.backup"
fi

# Set up tmux config
cp ./.tmux.conf ~/.tmux.conf
tmux source-file ~/.tmux.conf
echo "Tmux config set up"
# Install pimpmykali
echo "Installing and running Pimp My Kali..."
rm -rf pimpmykali/
git clone https://github.com/Dewalt-arch/pimpmykali
cd pimpmykali
sudo ./pimpmykali.sh

echo "Pimp My Kali completed."

source ~/.zshrc

echo "Thanks for using the setup script!"
echo "Rebooting the system..."
sleep 3

reboot