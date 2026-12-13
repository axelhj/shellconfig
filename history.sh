export HISTFILE="$HOME/.shell_history"
export HISTSIZE=2147483647

if [ -n "${ZSH_VERSION:-}" ]; then
  SAVEHIST=$HISTSIZE
  setopt APPEND_HISTORY INC_APPEND_HISTORY
  unsetopt EXTENDED_HISTORY SHARE_HISTORY
elif [ -n "${BASH_VERSION:-}" ]; then
  export HISTFILESIZE=$HISTSIZE
  shopt -s histappend
  PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
fi
