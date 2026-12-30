rs := "rsync -rtih --no-perms --delete"

default:
  @just --list

# run everything below
all: komo flow ffetch nvim mpv

komo *args:
  @{{rs}} {{args}} \
  "/mnt/c/Users/$USER/.config/komorebi/" \
  "$HOME/.dot/home/.config/komorebi/"

flow *args:
  @{{rs}} {{args}} \
    --delete-excluded \
    --exclude='*.bak' --exclude='cache_*' --exclude='owned_api_key.*' \
    --exclude='Flow.Launcher.Plugin.OneTimePassword/' \
    --exclude='UserSelectedRecord.json' --exclude='MultipleTopMostRecord.json' \
    --exclude='History*' \
    --include='Settings/***' --include='Themes/***' --exclude='*' \
    "$(ls -d /mnt/c/Users/$USER/Documents/FlowLauncher/app-*/UserData | sort -V | tail -1)/" \
    "$HOME/.dot/home/Documents/FlowLauncher/UserData/"

ffetch *args:
  @{{rs}} {{args}} \
  "/mnt/c/Users/$USER/Documents/fastfetch/" \
  "$HOME/.dot/home/Documents/fastfetch/"

nvim *args:
  @{{rs}} {{args}} \
  "/mnt/c/Users/$USER/AppData/Local/nvim/" \
  "$HOME/.dot/home/AppData/Local/nvim/"

mpv *args:
  @{{rs}} {{args}} \
  "/mnt/c/Users/$USER/AppData/Roaming/mpv/" \
  "$HOME/.dot/home/AppData/Roaming/mpv/"
