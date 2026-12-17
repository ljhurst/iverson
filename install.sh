#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

main() {
  local targets=() skills=() detected target skill
  parse_args "$@"
  if ((${#targets[@]} == 0)); then
    detected="$(detect_targets)"
    while read -r target; do
      targets+=("$target")
    done <<<"$detected"
  fi
  if ((${#skills[@]} == 0)); then
    skills=("$repo_dir"/skills/*/)
  fi
  for target in "${targets[@]}"; do
    for skill in "${skills[@]}"; do
      link_skill "${skill%/}" "$(skills_dir_for "$target")"
    done
  done
}

# Fills the caller's targets and skills arrays.
parse_args() {
  local arg
  for arg in "$@"; do
    if [[ "$arg" == claude || "$arg" == cursor ]]; then
      targets+=("$arg")
    elif [[ -n "$arg" && -d "$repo_dir/skills/$arg" ]]; then
      skills+=("$repo_dir/skills/$arg")
    else
      echo "error: '$arg' is neither a target nor a skill" >&2
      usage
      return 1
    fi
  done
}

detect_targets() {
  local tool found=0
  for tool in claude cursor; do
    if [[ -d "$HOME/.$tool" ]]; then
      echo "$tool"
      found=1
    fi
  done
  if ((found == 0)); then
    echo "error: neither ~/.claude nor ~/.cursor exists; name a target" >&2
    usage
    return 1
  fi
}

skills_dir_for() {
  echo "$HOME/.$1/skills"
}

link_skill() {
  local source="$1" target_dir="$2" target
  target="$target_dir/$(basename "$source")"

  if [[ -e "$target" && ! -L "$target" ]]; then
    echo "error: $target exists and is not a symlink; move it aside and re-run" >&2
    return 1
  fi
  mkdir -p "$target_dir"
  ln -sfn "$source" "$target"
  echo "linked $target"
}

usage() {
  cat >&2 <<'EOF'
usage: install.sh [claude] [cursor] [skill...]

With no targets, installs for each tool whose home directory exists.
With no skills, installs every skill under skills/.
EOF
}

main "$@"
