# @vinialx zsh profile configuration

# source "$HOME/dotfiles/shell/zsh/greetings.zsh"

alias monitor-home='mkdir -p ~/.local/state && echo home > ~/.local/state/hypr-profile && hyprctl reload'
alias monitor-office='mkdir -p ~/.local/state && echo office > ~/.local/state/hypr-profile && hyprctl reload'

alias nxcfg='nv /home/vinicius/dotfiles/nix/home.nix'
alias nxupd='sudo nixos-rebuild switch'
alias nxclr='sudo nix-collect-garbage'
alias nxclrd='sudo nix-collect-garbage -d'
alias nv='nvim'
alias inv='nvim $(fzf -m --preview="bat --color=always {}")'
alias brd='bun run dev'
alias brb='bun run build'
alias kiro="kiro-cli"

alias taskmgrbk-ssh='fly ssh console -a wires-task-manager-server'
alias taskmgrcl-ssh='fly ssh console -a wires-task-manager-client'

#git aliases.
alias g=git
alias ga='git add'
alias gaa='git add --all'
alias gapa='git add --patch'
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbda='git branch --no-color --merged | command grep -vE "^(\*|\s*(master|develop|dev)\s*$)" | command xargs -n 1 git branch -d'
alias gbl='git blame -b -w'
alias gbnm='git branch --no-merged'
alias gbr='git branch --remote'
alias gbs='git bisect'
alias gbsb='git bisect bad'
alias gbsg='git bisect good'
alias gbsr='git bisect reset'
alias gbss='git bisect start'
alias gc='git commit -v'
alias 'gc!'='git commit -v --amend'
alias gca='git commit -v -a'
alias 'gca!'='git commit -v -a --amend'
alias gcam='git commit -a -m'
alias 'gcan!'='git commit -v -a --no-edit --amend'
alias 'gcans!'='git commit -v -a -s --no-edit --amend'
alias gcb='git checkout -b'
alias gcd='git checkout develop'
alias gcf='git config --list'
alias gcl='git clone --recursive'
alias gclean='git clean -fd'
alias gcm='git checkout master'
alias gcmsg='git commit -m'
alias 'gcn!'='git commit -v --no-edit --amend'
alias gco='git checkout'
alias gcount='git shortlog -sn'
alias gcp='git cherry-pick'
alias gcpa='git cherry-pick --abort'
alias gcpc='git cherry-pick --continue'
alias gcs='git commit -S'
alias gcsm='git commit -s -m'
alias gd='git diff'
alias gdca='git diff --cached'
alias gdct='git describe --tags `git rev-list --tags --max-count=1`'
alias gdt='git diff-tree --no-commit-id --name-only -r'
alias gdw='git diff --word-diff'
alias gf='git fetch'
alias gfa='git fetch --all --prune'
alias gfo='git fetch origin'
alias gg='git gui citool'
alias gga='git gui citool --amend'
alias ggpull='git pull origin $(git_current_branch)'
alias ggpush='git push origin $(git_current_branch)'
alias ggsup='git branch --set-upstream-to=origin/$(git_current_branch)'
alias ghh='git help'
alias gignore='git update-index --assume-unchanged'
alias gignored='git ls-files -v | grep "^[[:lower:]]"'
alias git-svn-dcommit-push='git svn dcommit && git push github master:svntrunk'
alias gk='\gitk --all --branches'
alias gke='\gitk --all $(git log -g --pretty=%h)'
alias gl='git pull'
alias glg='git log --stat'
alias glgg='git log --graph'
alias glgga='git log --graph --decorate --all'
alias glgm='git log --graph --max-count=10'
alias glgp='git log --stat -p'
alias glo='git log --oneline --decorate'
alias glog='git log --oneline --decorate --graph'
alias gloga='git log --oneline --decorate --graph --all'
alias glol='git log --graph --pretty='\''%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'\'' --abbrev-commit'
alias glola='git log --graph --pretty='\''%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'\'' --abbrev-commit --all'
alias glp=_git_log_prettily
alias glum='git pull upstream master'
alias gm='git merge'
alias gmom='git merge origin/master'
alias gmt='git mergetool --no-prompt'
alias gmtvim='git mergetool --no-prompt --tool=vimdiff'
alias gmum='git merge upstream/master'
alias gp='git push'
alias gpd='git push --dry-run'
alias gpoat='git push origin --all && git push origin --tags'
alias gpristine='git reset --hard && git clean -dfx'
alias gpsup='git push --set-upstream origin $(git_current_branch)'
alias gpu='git push upstream'
alias gpv='git push -v'
alias gr='git remote'
alias gra='git remote add'
alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbi='git rebase -i'
alias grbm='git rebase master'
alias grbs='git rebase --skip'
alias grep='grep  --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn}'
alias grh='git reset HEAD'
alias grhh='git reset HEAD --hard'
alias grmv='git remote rename'
alias grrm='git remote remove'
alias grset='git remote set-url'
alias grt='cd $(git rev-parse --show-toplevel || echo ".")'
alias gru='git reset --'
alias grup='git remote update'
alias grv='git remote -v'
alias gsb='git status -sb'
alias gsd='git svn dcommit'
alias gsi='git submodule init'
alias gsps='git show --pretty=short --show-signature'
alias gsr='git svn rebase'
alias gss='git status -s'
alias gst='git status'
alias gsta='git stash save'
alias gstaa='git stash apply'
alias gstc='git stash clear'
alias gstd='git stash drop'
alias gstl='git stash list'
alias gstp='git stash pop'
alias gsts='git stash show --text'
alias gsu='git submodule update'
alias gts='git tag -s'
alias gtv='git tag | sort -V'
alias gunignore='git update-index --no-assume-unchanged'
alias gunwip='git log -n 1 | grep -q -c "\-\-wip\-\-" && git reset HEAD~1'
alias gup='git pull --rebase'
alias gupv='git pull --rebase -v'
alias gwch='git whatchanged -p --abbrev-commit --pretty=medium'
alias gwip='git add -A; git rm $(git ls-files --deleted) 2> /dev/null; git commit --no-verify -m "--wip-- [skip ci]"'
alias gpfwl='git push --force-with-lease'

# rtk configuration.
export PATH="$HOME/.local/bin:$PATH"

# direnv configuration.
eval "$(direnv hook zsh)"

# zoxide configuration.
export _ZO_FZF_OPTS="--height 40% --reverse --border"
eval "$(zoxide init zsh --cmd cd)"

# fzf configuration.
eval "$(fzf --zsh)"

# zoxide + fzf functions.
cpz() {
  local dest_search="${@[-1]}"
  local files=("${@[1,-2]}")
  local target
  
  target=$(zoxide query -i "$dest_search")
  
  if [ -n "$target" ]; then
    cp -r "${files[@]}" "$target"
    echo "copied to: $target"
  fi
}

mvz() {
  local dest_search="${@[-1]}"
  local files=("${@[1,-2]}")
  local target
  
  target=$(zoxide query -i "$dest_search")
  
  if [ -n "$target" ]; then
    mv "${files[@]}" "$target"
    echo "moved to: $target"
  fi
}

#custom nix search.
nxsrch() {
  nix-search-tv print |
    fzf \
      --height=100% \
      --layout=reverse \
      --border \
      --prompt="󱄅  Nix > " \
      --preview='nix-search-tv preview {}' \
      --preview-window='right:55%:wrap'
}

#integration zoxide & fzf.
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

#tmux automatic initialization.
if [[ -z "$TMUX" && -n "$PS1" ]]; then
  tmux attach-session -t main || tmux new-session -s main
fi

#starship transient prompt.
autoload -Uz add-zle-hook-widget add-zsh-hook

_transient_prompt() {
    [[ -n "$BUFFER" ]] || return 0

    TRANSIENT_SAVED_PROMPT="$PROMPT"
    TRANSIENT_SAVED_RPROMPT="$RPROMPT"

    PROMPT='$(starship module character)'
    RPROMPT=''

    zle reset-prompt
}

_transient_precmd() {
    if [[ -v TRANSIENT_SAVED_PROMPT ]]; then
        PROMPT="$TRANSIENT_SAVED_PROMPT"
        RPROMPT="$TRANSIENT_SAVED_RPROMPT"

        unset TRANSIENT_SAVED_PROMPT TRANSIENT_SAVED_RPROMPT
    fi
}

add-zle-hook-widget zle-line-finish _transient_prompt
add-zsh-hook precmd _transient_precmd
