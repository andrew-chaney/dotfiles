# Load OS-specific config (config-linux.fish / config-darwin.fish) if present
set -l __os_config

alias lg lazygit

switch (uname)
    case Linux
        set __os_config (status dirname)/config-linux.fish
    case Darwin
        set __os_config (status dirname)/config-darwin.fish
end
if test -n "$__os_config"; and test -f $__os_config
    source $__os_config
end

if status is-interactive
    # Load Ghostty shell integration explicitly so nested shells get it too
    if set -q GHOSTTY_RESOURCES_DIR
        source "$GHOSTTY_RESOURCES_DIR/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish"
    end

    if type -q starship
        starship init fish | source
    end

    # Completions + shell integration (lets `gwq cd` / `gwq add` cd in this shell)
    if type -q gwq
        gwq completion fish | source
    end
end
