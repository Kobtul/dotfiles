set fish_greeting

~/.local/bin/mise activate fish | source

# Aliases

alias cat 'bat --plain --pager=never'
alias claude 'claude --allow-dangerously-skip-permissions'
alias ls 'lsd --group-directories-first'

# Abbrs

abbr c 'clear'

abbr gp 'git pull'
abbr grm 'git fetch origin (git main-branch):(git main-branch) && git rebase (git main-branch)'
abbr gpf 'git push --force-with-lease --force-if-includes'
abbr gl 'git log --oneline'

abbr prc 'gh pr create --web'
abbr prv 'gh pr view --web'

abbr kc 'kubectl config use-context'

if command -v pbcopy &>/dev/null
    abbr cbc pbcopy
    abbr cbp pbpaste
    alias cwd "pwd | tr -d '\n' | pbcopy"
else if command -v wl-copy &>/dev/null
    abbr cbc wl-copy
    abbr cbp wl-paste
    alias cwd "pwd | tr -d '\n' | wl-copy"
end

# Colorized man output

# LESS_TERMCAP_* hold escape codes, which break env serializers such as the Hermes launchd plist.
set -gx LESS '-R -s --use-color -Dd+c -Du+B -Dskw -Dk+r'
