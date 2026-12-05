#!/bin/bash
# Daily portfolio sync, run by launchd on this Mac (see install_mac_schedule.sh).
# Uses your existing `gh` and Claude Code logins: no API keys.
#
# Works in its own clone (~/.portfolio-sync/repo), never in your working copy.
# New projects -> pushes branch auto/new-projects and opens a pull request.
# GitHub's build-resume workflow then rebuilds resume.pdf on that branch.
#
#   automation/run_daily.sh           # run (at most once a day)
#   automation/run_daily.sh --force   # run even if it already ran today
set -euo pipefail

REPO="suhasrahul/suhasrahul.github.io"
BRANCH="auto/new-projects"
HOME_DIR="$HOME/.portfolio-sync"
WORK="$HOME_DIR/repo"
STAMP="$HOME_DIR/last-run"
today=$(date +%F)

mkdir -p "$HOME_DIR"
echo "=== $(date '+%F %T') ==="

if [ "${1:-}" != "--force" ] && [ "$(cat "$STAMP" 2>/dev/null)" = "$today" ]; then
  echo "already ran today"
  exit 0
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "gh is not logged in (or offline); will try again later"
  exit 1
fi

# Don't regenerate (and overwrite your edits to) a pull request you haven't merged yet.
open_prs=$(gh pr list -R "$REPO" --head "$BRANCH" --state open --json number --jq length)
if [ "$open_prs" != "0" ]; then
  echo "a sync pull request is still open; merge or close it first"
  echo "$today" > "$STAMP"
  exit 0
fi

if [ ! -d "$WORK/.git" ]; then
  gh repo clone "$REPO" "$WORK" -- --quiet
fi
cd "$WORK"
git fetch --quiet origin
git checkout --quiet -B main origin/main
git reset --quiet --hard origin/main
git clean -fdq

python3 automation/sync_projects.py

if git diff --quiet; then
  echo "nothing to commit"
elif git diff --quiet -- index.html; then
  # Only skipped / waiting repos were recorded: put that on main so they aren't re-checked.
  git commit --quiet -m "Record repos checked by project sync" -- automation/state.json
  git push --quiet origin main
  echo "recorded skipped/waiting repos on main"
else
  added=$(git diff -U0 -- automation/state.json | sed -n 's/^+ *"title": "\(.*\)"$/\1/p' | paste -sd ',' - | sed 's/,/, /g')
  git checkout --quiet -B "$BRANCH"
  git commit --quiet -am "Add new projects: $added"
  git push --quiet --force origin "$BRANCH"
  gh pr create -R "$REPO" --base main --head "$BRANCH" \
    --title "Add new projects to portfolio and resume" \
    --body "New projects: **$added**

Claude wrote these from each repo's README. Check the wording and facts, edit on this branch if needed, then merge to publish. GitHub rebuilds \`resume.pdf\` on this branch in a minute or two.

Changed: \`index.html\` (cards + project count), \`resume/resume.md\`, \`automation/state.json\`."
  git checkout --quiet main
fi

echo "$today" > "$STAMP"
echo "done"
