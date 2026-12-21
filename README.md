# dotfiles

## linux-personal

1. Install git
    1. `sudo apt install git`
1. Set up SSH public key and add it to server's config
    1. `ssh-keygen`
    1. Press enter for all questions (default file locataion, empty passphrase)
    1. `cat ~/.ssh/id_ed25519.pub`
    1. Copy the public key and add it to my server's `/home/rogelio/.ssh/authorized_keys` file.
    1. Copy the public key and add it to my server's `/home/git/.ssh/authorized_keys` file.
1. Set up dotfiles repo:
    1. `cd "$HOME"`
    1. `git clone https://github.com/Cananito/dotfiles.git "$HOME"/dotfiles`
    1. `cd "$HOME"/dotfiles`
    1. `git config --local user.email cananito@gmail.com`
1. `sh $HOME/dotfiles/setup-scripts/linux-personal/all.sh`

## linux-server

1. SSH into server with root account.
1. Disable password dictionary check
    1. `sudo vim /etc/pam.d/common-password`
    1. Add `dictcheck=0` to the `pam_pwquality.so` line.
    1. Exit vim.
1. Set up rogelio account
    1. `sudo adduser rogelio` (use password from accounts.txt, empty the rest)
    1. `sudo usermod -aG sudo rogelio`
1. SSH into server with rogelio account.
1. Add local the public key(s) from local computer(s) to SSH authorized keys
    1. `mkdir ~/.ssh`
    1. `chmod 700 ~/.ssh`
    1. `vim .ssh/authorized_keys`
    1. Paste public key from local computer (`cat ~/.ssh/id_ed25519.pub` e.g.)
    1. `chmod 600 ~/.ssh/authorized_keys`
1. Install git
    1. `sudo apt install git`
1. Set up dotfiles repo:
    1. `cd "$HOME"`
    1. `git clone https://github.com/Cananito/dotfiles.git "$HOME"/dotfiles`
    1. `cd "$HOME"/dotfiles`
    1. `git config --local user.email cananito@gmail.com`
    1. `cd "$HOME"`
1. `sh $HOME/dotfiles/setup-scripts/linux-server/all.sh`
1. Set up git user (all.sh has the automation for this commented out)
    1. `sudo adduser git`
    1. `su git`
    1. `cd`
    1. `mkdir ~/.ssh`
    1. `chmod 700 ~/.ssh`
    1. `vim .ssh/authorized_keys`
    1. Paste public key from local computer (`cat ~/.ssh/id_ed25519.pub` e.g.)
    1. `chmod 600 ~/.ssh/authorized_keys`
    1. `chsh git -s /usr/bin/git-shell`
    1. `exit`
1. Set up bare git repos in git user (TODO: move this to a setup-script)
    1. `sudo git init --bare /home/git/barbellcalc.git`
    1. `sudo git init --bare /home/git/c_dev.git`
    1. `sudo git init --bare /home/git/dictionary.git`
    1. `sudo git init --bare /home/git/dotfiles.git`
    1. `sudo git init --bare /home/git/notebooks.git`
    1. `sudo git init --bare /home/git/rogelios_website.git`
    1. `sudo git init --bare /home/git/asm_dev.git`
    1. `sudo git init --bare /home/git/web_dev.git`
    1. `sudo git init --bare /home/git/world_cup_simulator.git`
    1. `sudo mkdir /home/git/archived`
    1. `sudo git init --bare /home/git/archived/flash_cards.git`
    1. `sudo git init --bare /home/git/archived/txt_editor.git`
    1. `sudo git init --bare /home/git/archived/soundboard.git`
    1. `sudo git init --bare /home/git/archived/SwiftComputerScience.git`
    1. `sudo git init --bare /home/git/archived/SwiftPlaygrounds.git`
    1. `sudo git init --bare /home/git/archived/LocalizationCSV.git`
    1. `sudo git init --bare /home/git/archived/LittleConsole.git`
    1. `sudo git init --bare /home/git/archived/BezierHeart.git`
    1. `sudo git init --bare /home/git/archived/CananitoControls.git`
1. Push all git repos from a local machine to this server.
1. Set up certbot
    1. `certbot --nginx`

## mac-personal (non-existent at the moment)

1. Download and install Xcode or "Command Line Tools for Xcode".
1. Set up dotfiles repo:
    1. `cd "$HOME"`
    1. `git clone https://github.com/Cananito/dotfiles.git "$HOME"/dotfiles`
    1. `cd "$HOME"/dotfiles`
    1. `git config --local user.email cananito@gmail.com`
1. `sh $HOME/dotfiles/setup-scripts/mac-personal/all.sh`
1. Set up iTerm2 config.
    1. Go to Settings > General > Settings > Import All Settings and Data...
    1. Choose `~/dotfiles/iTerm2-mac/iTerm2 State.itermexport`.
    1. Go to Profiles > Other Actions... > Import JSON Profiles...
    1. Choose `~/dotfiles/iTerm2-mac/Cananito.json`. Set it as the default.
1. Set up Terminall.app config.
    1. Go to Settings > Profiles > ... dropdown > Import...
    1. Choose `~/dotfiles/Terminal-mac/Basic Monaco.terminal`. Set it as the default.
    1. View > Show Tab Bar.
1. Set up screenshots location.
    1. Open Screenshot app > Options > Save to > Downloads.
