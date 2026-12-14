# =====================
# === Tmux Keybinds ===
# =====================

# ctrl-s prefix
set -g prefix C-s

# send prefix
bind C-s send-prefix

# reload config
bind R source ~/.config/tmux/tmux.conf \; display 'config reloaded!'

# copy mode
bind a copy-mode
bind -T copy-mode-vi v send -X begin-selection
bind -T copy-mode-vi y send -X copy-selection
bind -T copy-mode-vi r send -X rectangle-toggle

# paste text
bind p paste-buffer

# split window
bind v split-window -h
bind h split-window -v

# switch windows
bind [ select-window -p
bind ] select-window -n

# switch sessions
bind N switch-client -p
bind n switch-client -n

# open or detach popup session
bind C-p \
  if-shell "[[ \"$(tmux display-message -p '#S')\" == 'popup' ]]" \
    'detach' \
    "popup -E -h 75% -w 75% 'tmuxinator start popup; tmux attach -t popup'"

# switch panes
bind -n M-h select-pane -L
bind -n M-j select-pane -D
bind -n M-k select-pane -U
bind -n M-l select-pane -R

# switch windows
bind -n M-1 select-window -t :1
bind -n M-2 select-window -t :2
bind -n M-3 select-window -t :3
bind -n M-4 select-window -t :4
bind -n M-5 select-window -t :5
bind -n M-6 select-window -t :6
bind -n M-7 select-window -t :7
bind -n M-8 select-window -t :8
bind -n M-9 select-window -t :9

# vim keybinds
set -g mode-keys vi
