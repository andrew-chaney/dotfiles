# Put Homebrew (Linuxbrew) on PATH, plus MANPATH/INFOPATH
if test -x /home/linuxbrew/.linuxbrew/bin/brew
    /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end
