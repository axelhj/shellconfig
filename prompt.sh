echo "loading prompt"
if [ -n "${ZSH_VERSION:-}" ]; then
  echo "for zsh"
	PROMPT='%1~ %# '
  PROMPT2='> '
elif [ -n "${BASH_VERSION:-}" ]; then
  echo "for bash"
  PS1='\W \$ '
  PS2='> '
fi
