# Load OS-specific config (config-linux.fish / config-darwin.fish) if present
set -l __os_config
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
    # Commands to run in interactive sessions can go here
end
