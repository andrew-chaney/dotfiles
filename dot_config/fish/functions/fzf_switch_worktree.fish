# Pick any main checkout or worktree of the repos in ~/workspace and cd to it.
# Uses `git worktree list` per repo rather than `gwq list -g`, because gwq only
# scans its basedir (~/workspace/.worktrees) and would miss the main checkouts.
function fzf_switch_worktree
    set -l selection (
        for repo in ~/workspace/*/.git
            set -l root (path dirname $repo)
            set -l name (path basename $root)
            git -C $root worktree list --porcelain 2>/dev/null | awk -v name=$name '
                /^worktree / { path = substr($0, 10) }
                /^branch /   { branch = substr($0, 19) }
                /^detached/  { branch = "(detached)" }
                /^$/         { if (path != "") printf "%s\t%s\t%s\n", name, branch, path; path = ""; branch = "" }
                END          { if (path != "") printf "%s\t%s\t%s\n", name, branch, path }
            '
        end | fzf --layout reverse --delimiter \t --with-nth 1,2 \
            --preview 'git -C {3} log --oneline --color=always -20'
    )
    if test -n "$selection"
        builtin cd (string split \t -- $selection)[3]
        commandline -r ''
    end
    commandline -f repaint
end
