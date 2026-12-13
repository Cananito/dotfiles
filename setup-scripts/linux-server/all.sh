SCRIPTS_DIR="$(dirname $0)"

sh "$SCRIPTS_DIR"/install-apt-packages.sh
sh "$SCRIPTS_DIR"/install-stow.sh
sh "$SCRIPTS_DIR"/install-vim.sh
sh "$SCRIPTS_DIR"/install-dotfiles.sh
# Some issues, set git user up manually for now.
# sh "$SCRIPTS_DIR"/setup-git-user.sh
sh "$SCRIPTS_DIR"/setup-git-repos.sh
