CURR_LOCATION="$PWD"
su git
cd
git init --bare barbellcalc.git
git init --bare rogelios_website.git
git init --bare c_dev.git
git init --bare dictionary.git
git init --bare notebooks.git
exit
cd "$CURR_LOCATION"
