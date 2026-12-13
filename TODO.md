# TODO

myt -2 fails to do kill

## Using \ to avoid long lines

Was introduced prerry late (3.2 ?) so causes errors when running older versions
for compatibility tests. Should be documented somewhere easy to find.

## Clipboard

current config works for 3.4 and up

## inner tmux navigation

outer tmux pane zoomed

inner tmux w1 has two panes w2 has one

if on w1 M-0 goes to w2, but then M-9, M-0 & M-- gets disabled

## 25-04-30 Clear pane shortcut issue

the root bind overrides the prefix bind as is, Consider to use something that can be done
in t2 without being eaten up by main env, ideally with a basic key for accessibility even
on limited keyboard scenarios

## Full access to your own plugins

Come up with a simple way to indicate using this notation where it is allowed

`set -g @plugin 'git@github.com/user/plugin'`

## plugins to check

[try to be mostly bind compatible](https://github.com/tmux-plugins/tmux-pain-control)

## M-9 & M-0 collides with ish_console

windows_handling() - M-9 & M-0 collides with ish_console

## investigate detach-on-destroy

for 24bit color, check if it is mosh session, if so ensure mosh >= 1.4

## Ensure that all sessions get the tpm_init_indicator set & cleared

### Python tools

need to reconfigure vscode so that they work again

- black
- bandit
- flake8
- pylint

## version parsing

Should be:
get_reported() - as stated by -V
get() - normalized to string, modified as
`next-` one subvers lower since all features might not be in
'-rc' simply stripped
and self.\_vers_actial can then be gone

## invesigate

set -g @plugin 'YlanAllouche/tmux-task-monitor'
