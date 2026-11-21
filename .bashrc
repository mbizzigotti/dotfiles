# Bash settings for interactive shells.
case $- in
    *i*) ;;
    *) return ;;
esac

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) [ ! -d "$HOME/.local/bin" ] || export PATH="$HOME/.local/bin:$PATH" ;;
esac

# Source - https://stackoverflow.com/a/19533853
# Posted by fotinakis, modified by community. See post 'Timeline' for change history
# Retrieved 2026-04-22, License - CC BY-SA 4.0
# Keep unlimited, timestamped history and append it after each command.
HISTCONTROL=ignoreboth
shopt -s histappend
export HISTFILESIZE=
export HISTSIZE=
export HISTTIMEFORMAT="[%F %T] "
export HISTFILE=~/.bash_eternal_history
PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# Refresh the terminal dimensions after each command.
shopt -s checkwinsize

# Enable lesspipe when available.
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Include the Debian chroot name in the prompt when available.
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# Use a colored prompt when the terminal supports it.
if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# Set the terminal title to user@host and the working directory.
case "$TERM" in
    xterm*|rxvt*)
        PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
        ;;
esac

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Load system Bash completion outside POSIX mode.
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

# Start Fish when installed locally, unless NO_FISH is set.
if [[ -x "$HOME/.local/bin/fish" ]] && [[ -z $NO_FISH ]]; then
    export SHELL="$HOME/.local/bin/fish"
    exec "$HOME/.local/bin/fish"
fi
