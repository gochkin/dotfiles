if status is-interactive
	#mcfly init fish | source
	starship init fish | source
	direnv hook fish | source
	zoxide init fish | source
	fzf --fish | source
end

fish_vi_key_bindings

