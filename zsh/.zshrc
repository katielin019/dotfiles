. "$HOME/.asdf/asdf.sh"

# append completions to fpath
fpath=(${ASDF_DIR}/completions $fpath)
# initialise completions with ZSH's compinit
autoload -Uz compinit && compinit

HISTSIZE=10000

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# docker config for ArchiveBox use
# export DOCKER_DEFAULT_PLATFORM=linux/arm64/v8
alias archivebox='docker compose run archivebox'

alias emacs='$(/Applications/Emacs.app/Contents/MacOS/Emacs "$@")'
alias icloud='cd ~/Library/Mobile\ Documents/com~apple~CloudDocs'
alias inspect='open -a Firefox\ Developer\ Edition'

# textmate shell support
export EDITOR="/usr/local/bin/mate -w"

# alias (aliasname)="command" -- https://www.reddit.com/r/commandline/comments/wf7oju/comment/iiueisz
alias gcl='git clone'
alias gs='git status'
alias ga.='git add .'
alias gco='git checkout'
alias gcm='git commit -m'
alias gpom='git push origin main'

# https://www.eficode.com/blog/10-levels-of-git-aliases-beginner-to-intermediate-concepts
alias frequentgit='history | cut -c 8- | grep git | sort | uniq -c  | sort -n -r | head -n 10'

mknew() { mkdir $1 && cd $1; git init; echo "# $1" > README.md; touch .gitignore; }

rmdir() { rm -r $1; }

[ -f "/Users/katielin/.ghcup/env" ] && . "/Users/katielin/.ghcup/env" # ghcup-env


# https://zwbetz.com/how-to-change-your-zsh-shell-prompt/
setopt PROMPT_SUBST

format_curr_git_branch() {
	local BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
	if [[ -n ${BRANCH} ]] ; then
		echo "(${BRANCH})"
	fi
}

export NEWLINE=$'\n'

# PROMPT='%F{#e0218A}%n%F{#21e0d8}@%m %F{#2be021}%1~ %# %F{reset_color}'
PROMPT='%F{#e0218A}%n@%m %F{#2be021}%1~ %# %F{reset_color}'
