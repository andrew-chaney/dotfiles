# `chezmoi cd` normally spawns a subshell (a child process can't change the
# parent shell's directory). Handle it here so the current shell cds instead.
function chezmoi --wraps chezmoi
    if test "$argv[1]" = cd
        cd (command chezmoi source-path)
    else
        command chezmoi $argv
    end
end
