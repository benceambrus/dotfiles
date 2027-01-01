# Path additions
set -x PATH ~/.local/bin $PATH

# Environment variables
if command -q nvim
    set -x EDITOR nvim
end
if command -q bat
    set -x SYSTEMD_PAGERSECURE true
    set -x SYSTEMD_PAGER "bat -l syslog -p"
end

# Let less/bat pass through Nerd Font private-use glyphs instead of showing <U+F023>
set -x LESSUTFCHARDEF "E000-F8FF:p,F0000-FFFFD:p,100000-10FFFD:p"

# Starship prompt
# starship init fish | source

# Oh-my-posh
oh-my-posh init fish --config ~/.config/oh-my-posh.omp.yml | source

# Aliases
## Check if commands are available before setting the aliases
function using
    type -q $argv[1]
end

## eza
if using eza
    alias ls eza
    alias ll "eza -lh --group"
end
