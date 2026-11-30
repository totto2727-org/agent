#!/usr/bin/env bash
# Inventory linked worktrees using local Git data. This helper does not fetch,
# query a forge, search conversations, remove files, or change refs.
set -euo pipefail
usage() { printf 'usage: worktree-audit.sh [-b|--base <ref>] [repo-path]\n'; }
base=''
case ${1:-} in
  -h|--help) usage; exit 0 ;;
  -b|--base) [[ $# -ge 2 ]] || { usage >&2; exit 2; }; base=$2; shift 2 ;;
esac
[[ $# -le 1 && ${1:-} != -* ]] || { usage >&2; exit 2; }
cd -- "${1:-.}"
git rev-parse --git-dir >/dev/null
if [[ -z $base ]]; then
  for ref in origin/HEAD origin/main origin/master; do
    if git rev-parse --quiet --verify "$ref^{commit}" >/dev/null; then base=$ref; break; fi
  done
fi
[[ -n $base ]] || { echo 'No local remote base. Specify -b <ref>.' >&2; exit 1; }
base_sha=$(git rev-parse --verify --end-of-options "$base^{commit}")
now=$(date +%s)
printf '# Local base: %s (%s)\nSIZE\tAGE\tANCESTOR\tSTATE\tBRANCH\tWORKTREE\n' "$base" "$base_sha"
first=true
while IFS= read -r -d '' field; do
  [[ $field == 'worktree '* ]] || continue
  wt=${field#worktree }
  if $first; then first=false; continue; fi
  if [[ ! -d $wt ]]; then printf '?\t?\t?\tunavailable\t?\t%q\n' "$wt"; continue; fi
  size=$(du -sh "$wt" | cut -f1) || size='?'
  if head_ts=$(git -C "$wt" log -1 --format='%ct' HEAD 2>/dev/null); then age="$(( (now - head_ts) / 86400 ))d"; else age='?'; fi
  branch=$(git -C "$wt" symbolic-ref --quiet --short HEAD) || branch='(detached)'
  if git -C "$wt" merge-base --is-ancestor HEAD "$base_sha"; then merged=yes; else merged=no; fi
  if ! changes=$(GIT_OPTIONAL_LOCKS=0 git -C "$wt" status --porcelain --ignored --untracked-files=normal); then state=unknown
  elif [[ -z $changes ]]; then state=clean
  else
    state=$(awk '
      /^\?\?/ { scratch++; next }
      /^!!/ { ignored++; next }
      { wip++ }
      END { printf "wip:%d,scratch:%d,ignored:%d", wip, scratch, ignored }
    ' <<< "$changes")
  fi
  printf '%s\t%s\t%s\t%s\t%s\t%q\n' "$size" "$age" "$merged" "$state" "$branch" "$wt"
done < <(git worktree list --porcelain -z) | sort -t$'\t' -k1,1 -rh
