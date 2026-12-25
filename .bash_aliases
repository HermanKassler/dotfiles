#!/bin/zsh


#------------------KTH------------------
alias compsec="~/bin/docker run -it --rm -v .:/workdir -w /workdir compsec"

#------------------GIT------------------
alias gitcam='git commit -a -m '
alias gits='git status'
alias gitA='git add -A'
alias gitp='git push'
alias gitc='git commit'
alias dotcam='git -C ~/dotfiles commit -a -m '
alias dotp='git -C ~/dotfiles push'
alias gl='git log --graph --abbrev-commit --decorate --format=format:'\''%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)'\'' --all'
alias gg='git-graph --color always | less -R -F'
alias lg='lazygit'

#------------------NVIM------------------
alias v='nvim'
alias v.='nvim .'
alias vdot='nvim ~/dotfiles/'
alias öq='echo "not in vim dumbass"'
alias öwq='echo "not in vim dumbass"'

#------------------TMUX------------------
alias tls='tmux ls'
alias tas='tmux attach -t'
alias ta='tmux attach'
alias td='tmux detach'

#------------------SSH------------------
alias sshkth='ssh toreste@student-shell.sys.kth.se'
[ "$TERM" = "xterm-kitty" ] && alias ssh="kitty +kitten ssh"
alias mntkth='sshfs toreste@student-shell.sys.kth.se ~/Documents/kth/ssh-mnt'
alias mntafs='sshfs toreste@student-shell.sys.kth.se:/afs/nada.kth.se/info/D-sektionen ~/Documents/kth/ssh-mnt'


#-----------------Tailscale------------
alias taildrop='tailscale file cp '

#-----------------CLIs/Related------------
alias neofetch='fastfetch'
alias dircp='pwd | wl-copy && echo "Copied pwd"'
alias y='yazi'
alias note='v /tmp/scratchpad'
alias top='btop'
alias mntwin='sudo mount /dev/sda3 /mnt/windows'
alias cdwin='cd /mnt/windows/Users/toreg/'
alias mtgn='v ~/Documents/MTGN/notes/'
alias notes='cd ~/Documents/kth/notes/notes && v home-1770477200.md'
alias lz='eza --icons=always --group-directories-first'
alias open='xdg-open'
alias ls='eza --icons=always --group-directories-first'
alias tree='eza --tree --icons=always --group-directories-last'

function cdir(){
    mkdir $1
    cd $1
}

function wiki(){
    local pattern=$(fdfind --base-directory /usr/share/doc/arch-wiki/html/en/ -t f --strip-cwd-prefix=always | sed 's/\.[^.]*$//'| fzf ) || return
    local file=$(fdfind . /usr/share/doc/arch-wiki/html/en/ | rg -m 1 $pattern)
    echo "Opening page for $pattern in browser"
    zen-browser "$file"
}

function zopen(){
    zathura $1 &
}

function lcroc(){
    croc relay&
    ip=$( hostname -i )
    croc --relay "$ip:9009" send $1 || killall croc
    killall croc
}

#------------------Movement------------------
alias cdkth='cd ~/Documents/kth'
alias dot='cd ~/dotfiles'
alias ..='cd ..'
alias ../..='cd ../..'

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always -L 1 --group-directories-first --icons=always {} | head -200; else bat --color=always --theme gruvbox-dark --line-range :500 {};fi"
# show_file_or_dir_preview="if [ -d {} ]; then eza --color=always {} | head -200; else bat --color=always --theme gruvbox-dark --line-range :500 {};fi"
function fd() {
    local dirname
    dirname=$(fdfind . ~/ -t d -H| fzf --preview "$show_file_or_dir_preview" --style=full) || return
    cd "$dirname"
}

function fdd() {
    local dirname
    dirname=$(fdfind . ./ -t d -H| fzf --preview "$show_file_or_dir_preview" --style=full) || return
    cd "$dirname"
}

function fda() {
    local dirname
    dirname=$(fdfind . / -t d -H| fzf --preview "$show_file_or_dir_preview" --style=full) || return
    cd "$dirname"
}

alias fivm='fvim'
alias fv='fvim'
function fvim() {
    local dirname
    dirname=$(fdfind . ~/ -H| fzf --preview "$show_file_or_dir_preview" -m --preview-window '~3' --style=full) || return
    nvim "$dirname"
}

function fva() {
    local dirname
    dirname=$(fdfind . / -H| fzf --preview "$show_file_or_dir_preview" -m --preview-window '~3' --style=full) || return
    nvim "$dirname"
}

alias fvd='fvimd'
function fvimd() {
    local dirname
    dirname=$(fdfind . ./ -H| fzf --preview  "$show_file_or_dir_preview" -m --preview-window '~3' --style=full) || return
    nvim "$dirname"
}

RG_PREFIX="rg --column --line-number --no-heading --color=always --smart-case "
INITIAL_QUERY="${*:-}"
function frg() {
rm -f /tmp/rg-fzf-{r,f}
fzf --ansi --disabled --query "$INITIAL_QUERY" \
    --bind "start:reload:$RG_PREFIX {q}" \
    --bind "change:reload:sleep 0.1; $RG_PREFIX {q} || true" \
    --bind 'ctrl-t:transform:[[ ! $FZF_PROMPT =~ ripgrep ]] &&
      echo "rebind(change)+change-prompt(1. ripgrep> )+disable-search+transform-query:echo \{q} > /tmp/rg-fzf-f; cat /tmp/rg-fzf-r" ||
      echo "unbind(change)+change-prompt(2. fzf> )+enable-search+transform-query:echo \{q} > /tmp/rg-fzf-r; cat /tmp/rg-fzf-f"' \
    --color "hl:-1:underline,hl+:-1:underline:reverse" \
    --prompt '1. ripgrep> ' \
    --delimiter : \
    --header 'CTRL-T: Switch between ripgrep/fzf' \
    --preview 'bat --color=always {1} --highlight-line {2}' \
    --preview-window '~3' \
    --style=full\
    --bind 'enter:become(nvim {1} +{2})'
}

fdiff() {
  local root
  root=$(git rev-parse --show-toplevel) || return

  f=$(git diff "$@" --name-only |  sed "s|^|$root/|"  |
    fzf -m --ansi \
      --preview "git diff $* --color=always -- {} | delta --width \$FZF_PREVIEW_COLUMNS" ) || return
    nvim "$f"

}


