CURR_LOCATION="$PWD"
cd "$HOME"/dotfiles
stow common
stow linux-server
if [ ! -e /etc/ssh/sshd_config_original ]; then
  sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config_original
fi
sudo rm /etc/ssh/sshd_config
sudo stow -t /etc/ssh/ sshd-server
sudo systemctl restart ssh
if [ ! -e /etc/shells_original ]; then
  sudo cp /etc/shells /etc/shells_original
fi
sudo rm /etc/shells
sudo stow -t /etc/ shells-server
cd "$CURR_LOCATION"
