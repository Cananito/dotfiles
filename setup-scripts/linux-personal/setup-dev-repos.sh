CURR_LOCATION="$PWD"
mkdir -p "$HOME"/repos
cd "$HOME"/repos

# TODO: Automate authentication.

git clone https://github.com/Cananito/notebooks.git
cd "$HOME"/repos/notebooks
git config --local user.email cananito@gmail.com
cd "$HOME"/repos

git clone https://github.com/Cananito/Cananito.github.io.git --recurse-submodules
cd "$HOME"/repos/Cananito.github.io
git config --local user.email cananito@gmail.com
cd "$HOME"/repos

git clone https://github.com/Cananito/c_dev.git
cd "$HOME"/repos/c_dev
git config --local user.email cananito@gmail.com
cd "$HOME"/repos

git clone https://github.com/Cananito/barbellcalc.git
cd "$HOME"/repos/barbellcalc
git config --local user.email cananito@gmail.com
cd "$HOME"/repos

cd "$CURR_LOCATION"
