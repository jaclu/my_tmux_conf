#!/bin/sh

#  where  my_tmux_conf is located
f_destination="$HOME"/.config/my_tmux_conf_location
[ ! -f "$f_destination" ] && {
    echo "Location of my_tmux_conf repo not stored, go to repo folder"
    echo "and run ./deploy to solve his"
    exit 1
}

my_tmux_conf_location=$(cat "$f_destination")
[ ! -d "$my_tmux_conf_location" ] && {
    echo "Location of my_tmux_conf repo incorrect, go to repo folder"
    echo "and run ./deploy to solve his"
    exit 1
}

# more detailed results, not sure yet if its worthwhile to display.
# py 3.12.2 Darwin  12M - 996
# iSH Debian 10 - iPad 7th 8 mins
#   py 3.12.2       13M - 996
# py 3.12.3 Linux   13M - 997
# iSH Alpine 3.20 - iPad 7th 8 mins
#   py 3.12.3       12.4M   - 996

echo
echo "On some systems like iSH, creating the venv can take a really"
echo "long time,  example: iPad 7th - 5 mins"
echo
echo "Running this in during 'myt --venv' will indicate status of the venv install."
echo "Be aware that sometimes it takes a while for any changes to happen,"
echo "so give it time..."
echo "Expected results when completed (they might go higher during the process)"
echo "are approximately:"

_uname_o=$(uname -o)
_uname_s=$(uname -s)
if [ "$_uname_o" = "Android" ]; then
    echo "  size  31M  -  file count: 1520"
elif [ "$_uname_s" = "Linux" ] || [ "$_uname_s" = "Darwin" ]; then
    echo "  size: 13M  -  file count:  999"
fi
echo

d_venv="$my_tmux_conf_location"/.venv
while true; do
    if [ -d "$d_venv" ]; then
        _du=$(du -sh "$d_venv")
        _files=$(find "$d_venv")
        _count=$(wc -l <<EOT
$_files
EOT
        )
        printf "size: %s   -  file count:  %s\n" "${_du%%[[:space:]]*}" "$_count"
    else
        echo "Not present ATM: $d_venv"
    fi
    sleep 2
done
