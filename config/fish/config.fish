if status is-interactive
	#mcfly init fish | source
	starship init fish | source
	direnv hook fish | source
	zoxide init fish | source
	fzf --fish | source
end

set --global fish_key_bindings fish_default_key_bindings

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/go4a/applications/google-cloud-sdk/path.fish.inc' ]; . '/home/go4a/applications/google-cloud-sdk/path.fish.inc'; end

