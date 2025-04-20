# dotfiles

These are my dotfiles. I use GNU Stow to manage them and used [this article](https://www.jakewiesler.com/blog/managing-dotfiles) as a starting point. It's a particularly helpful reference for setting up a neovim package, since neovim configurations are stored in `~/.config`. [This post](https://stevenrbaker.com/tech/managing-dotfiles-with-gnu-stow.html) is also a useful reference.

## info
I currently use a 13-inch, M1 Macbook Pro with 16GB of RAM. I use zsh as my default UNIX shell, but occasionally use bash for writing scripts.

## stowed packages
- emacs
- git
- nvim
- zsh

## stow commands
1. To unstow: `stow -D <package>` or `stow --delete <package>`
2. To stow: (from inside dotfiles directory) `stow <package>/`

E.g.:
```
$ cd ~/dotfiles
$ stow git
$ stow nvim
```

## config references
### git config
- https://tylercipriani.com/blog/2016/09/21/git-config-include-and-colors/
