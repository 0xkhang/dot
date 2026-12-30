# Git shortcuts, matching what zsh gets from oh-my-zsh's git plugin and .zshrc.
# Abbreviations expand into the full command as you type.
status is-interactive; or return

abbr -a g git
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gapa 'git add --patch'
abbr -a gb 'git branch'
abbr -a gba 'git branch --all'
abbr -a gbd 'git branch --delete'
abbr -a gbD 'git branch --delete --force'
abbr -a gc 'git commit --verbose'
abbr -a gca 'git commit --verbose --all'
abbr -a 'gc!' 'git commit --verbose --amend'
abbr -a gcam 'git commit --all --message'
abbr -a gcmsg 'git commit --message'
abbr -a gcb 'git checkout -b'
abbr -a gcm 'git checkout (git_main_branch)'
abbr -a gcp 'git cherry-pick'
abbr -a gcl 'git clone --recurse-submodules'
abbr -a gd 'git diff'
abbr -a gds 'git diff --staged'
abbr -a gf 'git fetch'
abbr -a gfa 'git fetch --all --prune'
abbr -a gl 'git pull'
abbr -a glog 'git log --oneline --decorate --graph'
abbr -a gloga 'git log --oneline --decorate --graph --all'
abbr -a gm 'git merge'
abbr -a gp 'git push'
abbr -a gpf 'git push --force-with-lease'
abbr -a gpsup 'git push --set-upstream origin (git branch --show-current)'
abbr -a grb 'git rebase'
abbr -a grbi 'git rebase --interactive'
abbr -a grba 'git rebase --abort'
abbr -a grbc 'git rebase --continue'
abbr -a grh 'git reset'
abbr -a grhh 'git reset --hard'
abbr -a grs 'git restore'
abbr -a grst 'git restore --staged'
abbr -a gsh 'git show'
abbr -a gst 'git status'
abbr -a gss 'git status --short'
abbr -a gsta 'git stash push'
abbr -a gstp 'git stash pop'
abbr -a gstl 'git stash list'
abbr -a gsw 'git switch'
abbr -a gswc 'git switch --create'

# From .zshrc
abbr -a lg lazygit

# gco: pick a branch with fzf and check it out (same as the zsh alias)
function gco --description 'git checkout a branch picked with fzf'
    if test (count $argv) -gt 0
        git checkout $argv
        return
    end
    set -l branch (git branch --format='%(refname:short)' | fzf)
    and git checkout $branch
end

function git_main_branch --description 'name of the main branch (main or master)'
    for b in main trunk mainline default master
        if git show-ref -q --verify refs/heads/$b
            echo $b
            return
        end
    end
    echo master
end
