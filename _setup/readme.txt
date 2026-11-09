New Mac Setup Script (https://gist.github.com/bradp/bea76b16d3325f5c47d4)
- ssh key gen
- install xcode stuff
- check for / install homebrew
- update homebrew
- install git
- setup git config
- install extra brew packages (tree, wget, svn, node, etc.)
- brew cleanup
- install homebrew cask
- copy dotfiles from github
- set zsh as shell (`chsh -s /bin/zsh`)
- install apps (cleanmymac, firefox, steam, spotify, iterm2, sublime-text2, onepassword, etc)
- install apps with cask (`brew cask install --appdir="/Applications" ${apps[@]}`)
- brew cask cleanup; brew cleanup
- mac settings !!

---

add to setup.sh :: disable creation of .DS_Store Files (https://service.alaska.edu/TDClient/36/Portal/KB/ArticleDet?ID=219)
- defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool TRUE
- defaults write com.apple.desktopservices DSDontWriteUSBStores -bool TRUE

---
other setup workflows:
- https://github.com/colbycheeze/dotfiles/blob/master/setup
- https://github.com/Karmenzind/dotfiles-and-scripts/blob/master/install.sh
- https://github.com/linhmtran168/mac_dotfiles/blob/master/install.sh
