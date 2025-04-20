# dotfiles

These are my dotfiles. I use GNU Stow to manage them and used [this article](https://www.jakewiesler.com/blog/managing-dotfiles) as a starting point. It's a particularly helpful reference for setting up a neovim package, since neovim configurations are stored in `~/.config`. [This post](https://stevenrbaker.com/tech/managing-dotfiles-with-gnu-stow.html) is also a useful reference.

## info
I currently use a 13-inch, M1 Macbook Pro with 16GB of RAM. I use zsh as my default UNIX shell, but occasionally use bash for writing scripts.

## stowed packages
- emacs
- git
- nvim
- zsh
- asdf
- tmux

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

### nvim config
- https://www.khuedoan.com/posts/minimal-neovim-setup-from-scratch

### tmux config
- https://minhhh.github.io/posts/setup-tmux-with-vim-for-mac (used for quick setup, has additional details on (re)mapping commands, customizing the status bar, and more)

## notes for future self
I use [asdf](https://asdf-vm.com/) to manage my ruby versions. I haven't used it for anything else as of yet, but I've enjoyed my experience with it, so I'd be open to using it to manage other tool versions.

I thought I used homebrew to install asdf but it doesn't seem like I did?? Kinda confused because I really doubt I compiled from source.

I created a directory called 'setup' but the only thing in there right now is a bunch of notes and links for my future self. [This](https://henry.codes/writing/how-i-set-up-a-new-laptop/) may serve as a useful reference for automating my setup workflow in the future.

Also, a reminder in case I forget (hopefully I won't): DO NOT INSTALL OH-MY-ZSH. It's very popular and it has a lot of bells and whistles, but when I installed it last time, it broke a bunch of stuff, so I don't think it's a worthwhile tradeoff.

https://github.com/squk/dotfiles

TMUX: https://hamvocke.com/blog/a-guide-to-customizing-your-tmux-conf/
