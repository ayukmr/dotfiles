# =====================
# === Fish Settings ===
# =====================

# hide greeting
set fish_greeting

# window title
function fish_title
    set -l command $argv[1]

    if [ -z $command ]
        echo (prompt_pwd) — (basename $SHELL)
    else
        # show current command
        echo (prompt_pwd) — (basename $SHELL) ◂ $command
    end
end

# quasi completion
complete -c qsi -f -n '__fish_is_first_arg' -a "(path basename ~/.local/state/quasi/*.json | string replace -r '\.json\$' '')"
