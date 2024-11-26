. "$HOME/.asdf/asdf.sh"

# append completions to fpath
fpath=(${ASDF_DIR}/completions $fpath)
# initialise completions with ZSH's compinit
autoload -Uz compinit && compinit

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

alias emacs='$(/Applications/Emacs.app/Contents/MacOS/Emacs "$@")'
alias icloud='cd ~/Library/Mobile\ Documents/com~apple~CloudDocs'

# textmate shell support
export EDITOR="/usr/local/bin/mate -w"

# alias (aliasname)="command" -- https://www.reddit.com/r/commandline/comments/wf7oju/comment/iiueisz
alias gcl='git clone'
alias gs='git status'
alias ga.='git add .'
alias gco='git checkout'
alias gcm='git commit -m'
alias gpom='git push origin main'


mknew() { mkdir $1 && cd $1; git init; echo "# $1" > README.md; touch .gitignore; }

rmdir() { rm -r $1; }
