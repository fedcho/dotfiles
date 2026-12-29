# Options
set fish_cursor_insert block 

# Abbreviations
abbr -a lh "ls -A | egrep '^\.'"
abbr -a kube 'kubectl'
abbr -a doco 'docker compose'
abbr -a dark "osascript -e 'tell application \"System Events\" to tell appearance preferences to set dark mode to not dark mode'"
abbr -a glo "git log --oneline -n20"
abbr -a gls 'git log --oneline --color=always | fzf --ansi --no-sort --preview "git show --color=always {1}" --bind "enter:execute(echo {1} | pbcopy)+abort"'
abbr -a gpf "git push --force-with-lease"
abbr -a gvr 'open $(git config --get remote.origin.url | sed -E "s/git@(.*):(.*)\.git/https:\/\/\1\/\2/")'
abbr -a gvp 'open $(git config --get remote.origin.url | sed -E "s/git@(.*):(.*)\.git/https:\/\/\1\/\2/")/pull-requests/'
abbr -a gvb 'open $(git config --get remote.origin.url | sed -E "s/git@(.*):(.*)\.git/https:\/\/\1\/\2/")/branch/$(git branch --show-current)'

# Environment
set -gx EDITOR nvim
set -gx K9S_CONFIG_DIR "$HOME/.config/k9s"
set -gx FZF_DEFAULT_OPTS "--bind 'ctrl-u:preview-half-page-up,ctrl-d:preview-half-page-down'"

# Additional paths
fish_add_path -m ~/.local/bin

if status is-interactive
  fzf --fish | source
  zoxide init fish | source
  mise activate fish | source
  command -q wt; and command wt config shell init fish | source
end

