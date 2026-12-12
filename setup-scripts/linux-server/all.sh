SCRIPTS_DIR="$PWD"/"$(dirname $0)"

sh "$SCRIPTS_DIR"/install-apt-packages.sh
sh "$SCRIPTS_DIR"/install-stow.sh
sh "$SCRIPTS_DIR"/install-dotfiles.sh
sh "$SCRIPTS_DIR"/setup-git-user.sh
sh "$SCRIPTS_DIR"/setup-git-repos.sh
