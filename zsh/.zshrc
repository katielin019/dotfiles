# pyenv setup
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# TextMate shell support
export PATH="/usr/local/bin:$PATH"
export EDITOR="/usr/local/bin/mate -w"

# Visual Studio Code CLI
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# Raspberry Pi Pico SDK
export PICO_SDK_PATH="$HOME/development/pico-sdk"

# nvm setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# asdf setup
. "$HOME/.asdf/asdf.sh"
fpath=(${ASDF_DIR}/completions $fpath)
autoload -Uz compinit && compinit

# GHCup setup (Haskell)
[ -f "/Users/katielin/.ghcup/env" ] && . "/Users/katielin/.ghcup/env"

# ==================== #

HISTSIZE=10000

# Aliases
# alias emacs='/Applications/Emacs.app/Contents/MacOS/Emacs'
alias icloud='cd ~/Library/Mobile\ Documents/com~apple~CloudDocs'
alias inspect='open -a Firefox\ Developer\ Edition'
alias now='date +"%Y-%m-%dT%H:%M:%SZ"'
alias l='ls -1 | grep -v "^[A-Z]"'
alias archivebox='docker compose run archivebox' # Docker config for ArchiveBox use

# ==================== #

# Prompt customization -- https://zwbetz.com/how-to-change-your-zsh-shell-prompt/
setopt PROMPT_SUBST

format_curr_git_branch() {
	local BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
	if [[ -n ${BRANCH} ]] ; then
		echo "(${BRANCH})"
	fi
}

export NEWLINE=$'\n'
# https://robotmoon.com/zsh-prompt-generator/
# PROMPT='%F{#e0218A}%-50<...<%~%<< %F{#2be021}%1 %# %F{reset_color}'
PROMPT="%{$(tput setaf 213)%}%2~ > %F{reset_color}"

# Created by `pipx` on 2025-07-31 18:26:12
export PATH="$PATH:/Users/katielin/.local/bin"

# ==================== #
# shell function to "alias" npm uninstall
npm() {
    if [[ "$1" = "u" ]]; then
        shift
        command npm uninstall "$@"
        echo "Cleaning up node_modules..."
        command npm prune
    else
        command npm "$@"
    fi
}

# ==================== #

# Previously used to give Homebrew installations precedence; trying to make the switch to pyenv so I'm commenting this out for now
# export PATH="/opt/homebrew/bin:$PATH"

# bun completions
[ -s "/Users/katielin/.bun/_bun" ] && source "/Users/katielin/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
. "/Users/katielin/.deno/env"
