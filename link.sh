#!/bin/sh
# Make skills and agents from this library available in every project on this computer.
#
#   ./link.sh                      list what is linked
#   ./link.sh <path>...            link a skill folder or an .agent.md file
#   ./link.sh --remove <path>...   take the link away again
#
# A link points into this clone, so `git pull` updates everything that is linked.
# A skill is linked for Claude Code and for Copilot, an agent only for Copilot: the
# agents here name their tools the way Copilot does, and Claude Code does not know them.
# Never replaces or removes anything that is not a link into this clone.
#
# Exit codes: 0 when done, 2 when something was refused.
library=$(cd "$(dirname "$0")" && pwd -P) || exit 2
code=0

refuse() { echo "Refused: $1" >&2; code=2; }

if [ $# -eq 0 ]; then
  for folder in "$HOME/.claude/skills" "$HOME/.copilot/skills" "$HOME/.copilot/agents"; do
    for link in "$folder"/*; do
      [ -L "$link" ] || continue
      target=$(readlink "$link")
      case $target in "$library"/*) ;; *) continue ;; esac
      gone=""
      [ -e "$link" ] || gone="  (gone from the library: remove this link)"
      echo "$link -> ${target#"$library"/}$gone"
    done
  done
  exit 0
fi

remove=""
if [ "$1" = --remove ]; then
  remove=yes
  shift
  [ $# -gt 0 ] || { refuse "name what to remove"; exit 2; }
fi

for given in "$@"; do
  # A path from here or from the root of the library, with or without a slash at the end.
  given=${given%/}
  path=${given#"$library"/}
  path=${path#./}
  case /$path/ in */../* | //*) refuse "$given is not a path in this library"; continue ;; esac
  source=$library/$path

  case $path in
    *.agent.md) kind=agents tools=".copilot"; [ -f "$source" ] && found=yes || found="" ;;
    *) kind=skills tools=".claude .copilot"; [ -f "$source/SKILL.md" ] && found=yes || found="" ;;
  esac
  [ -n "$found$remove" ] || { refuse "$given is not a skill folder or an .agent.md file here"; continue; }

  for tool in $tools; do
    folder=$HOME/$tool/$kind
    link=$folder/$(basename "$path")
    if [ -L "$link" ] && [ "$(readlink "$link")" = "$source" ]; then
      [ -n "$remove" ] || { echo "Already linked: $link"; continue; }
      rm "$link" && echo "Removed: $link" || code=2
    elif [ -n "$remove" ]; then
      echo "Not linked: $link"
    elif [ -e "$link" ] || [ -L "$link" ]; then
      refuse "$link is there already, and is not this one"
    else
      mkdir -p "$folder" && ln -s "$source" "$link" && echo "Linked: $link" || code=2
    fi
  done
done
exit $code
