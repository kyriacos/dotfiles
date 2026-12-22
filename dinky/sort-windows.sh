#!/bin/zsh
# Sends windows already open when dinky starts to their workspace.
# [[rules]] only fire for new windows. Floating windows are left alone.
# An app with no entry here stays on its current space.

typeset -A target=(
  com.google.Chrome               1
  com.mitchellh.ghostty           2
  dev.warp.Warp-Stable            2
  com.tinyspeck.slackmacgap       3
  com.tinyapp.TablePlus           3
  com.anthropic.claudefordesktop  4
)

# Apps matched by name, for bundle IDs that change between builds.
typeset -A by_name=(
  Cursor  2
)

sleep 2   # let login items finish opening

dinky list-windows --all --format '%{window-id}%{tab}%{workspace}%{tab}%{app-bundle-id}%{tab}%{app-name}%{tab}%{window-is-floating}' |
while IFS=$'\t' read -r id ws bundle name floating; do
  [[ $floating == true ]] && continue
  want=${by_name[$name]:-$target[$bundle]}
  [[ -z $want || $ws == $want ]] && continue
  dinky move-window-to-workspace "$want" --window-id "$id"
  sleep 0.1
done

dinky workspace 1
