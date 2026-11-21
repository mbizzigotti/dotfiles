fish_add_path --path "$HOME/.local/bin"
set -g fish_greeting ''

if status is-interactive; and command -q lsd
	alias ls='lsd'
	alias la='lsd -a'
	alias ll='lsd -l'
	alias tree='lsd --tree'
end
