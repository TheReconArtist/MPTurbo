#!/bin/bash
# Usage: bash connect-fork.sh "/path/to/your/GitHub repos"
set -euo pipefail
base=${1:?Choose an existing GitHub repos folder}
[[ -d "$base" ]] || { echo "Missing folder: $base" >&2; exit 1; }
fork=https://github.com/TheReconArtist/MPTurbo.git
upstream=https://github.com/harry0703/MoneyPrinterTurbo.git
repo="${base%/}/MPTurbo"
legacy="${base%/}/MoneyPrinterTurbo"

github_path() {
  local url
  url=$(git -C "$1" config --get "remote.$2.url" 2>/dev/null) || return 0
  case "$url" in
    https://github.com/*) url=${url#https://github.com/} ;;
    git@github.com:*) url=${url#git@github.com:} ;;
    ssh://git@github.com/*) url=${url#ssh://git@github.com/} ;;
    *) echo unknown; return ;;
  esac
  echo "${url%.git}"
}
recognized_checkout() {
  [[ -d "$1" ]] && [[ "$(git -C "$1" rev-parse --show-prefix 2>/dev/null)" == "" ]] && {
    case "$(github_path "$1" origin)" in
      TheReconArtist/MPTurbo|harry0703/MoneyPrinterTurbo) return 0 ;;
      TheReconArtist/MoneyPrinterTurbo|"") [[ "$(github_path "$1" upstream)" == harry0703/MoneyPrinterTurbo ]] ;;
      *) return 1 ;;
    esac
  }
}
if [[ ! -e "$repo" ]] && recognized_checkout "$legacy"; then
  repo="$legacy"
fi
if [[ ! -e "$repo" ]]; then
  git clone "$fork" "$repo"
elif ! recognized_checkout "$repo"; then
  echo "Please choose a different repos folder. The existing $repo belongs to another project." >&2
  exit 1
fi
case "$(github_path "$repo" upstream)" in
  "") git -C "$repo" remote add upstream "$upstream" ;;
  harry0703/MoneyPrinterTurbo) ;;
  *) echo "Existing upstream points elsewhere in $repo. Review its remote settings." >&2; exit 1 ;;
esac
case "$(github_path "$repo" origin)" in
  "") git -C "$repo" remote add origin "$fork" ;;
  TheReconArtist/MPTurbo) ;;
  *) git -C "$repo" remote set-url origin "$fork" ;;
esac
git -C "$repo" fetch origin main:refs/remotes/origin/main
if git -C "$repo" show-ref --verify --quiet refs/heads/main; then
  git -C "$repo" branch --set-upstream-to=origin/main main
fi
echo "Your GitHub checkout is ready in $repo"
