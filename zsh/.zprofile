eval "$(/opt/homebrew/bin/brew shellenv)"

# Created by `pipx` on 2025-07-31 18:26:12
export PATH="$PATH:/Users/katielin/.local/bin"

# https://robotmoon.com/zsh-prompt-generator/
# # %1~ == current directory, replacing the home dir with ~
# # %d  == current working directory
# # %M  == full machine host name
# # %#  == '#' if shell is running with privileges, '%' if not
# PROMPT="%{$(tput setaf 12)%}%d~ %{$(tput sgr0%)%}$ "
#
# # PROMPT='%F{#e0218A}%-50<...<%~%<< %F{#2be021}%1 %# %F{reset_color}'

# https://zsh.sourceforge.io/Doc/Release/Prompt-Expansion.html
# https://sureshjoshi.com/development/zsh-prompts-that-dont-suck

PROMPT='%2~ > '
