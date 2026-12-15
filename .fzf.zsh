# Setup fzf
# ---------
if [[ ! "$PATH" == /home/thomas/.fzf/bin* ]]; then
  PATH="/home/thomas/.fzf/bin${PATH:+:${PATH}}"
fi

source <(fzf --zsh)
