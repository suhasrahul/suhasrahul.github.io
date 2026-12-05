#!/bin/bash
# Daily portfolio sync, run by launchd on this Mac (see install_mac_schedule.sh).
# Uses your existing `gh` and Claude Code logins: no API keys.
#
# Works in its own clone (~/.portfolio-sync/repo), never in your working copy.
# Runs sync_projects.py (new repos) and sync_experience.py (significant work at a job).
# Any change to the site or resume -> pushes branch auto/new-projects and opens a pull request.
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

SUMMARY="$HOME_DIR/summary.txt"
: > "$SUMMARY"
export PORTFOLIO_SUMMARY_FILE="$SUMMARY"
python3 automation/sync_projects.py
python3 automation/sync_experience.py

if git diff --quiet; then
  echo "nothing to commit"
elif git diff --quiet -- index.html resume/resume.md; then
  # Only skipped / waiting / not-significant items were recorded: put that on main
  # so they aren't checked again.
  git commit --quiet -m "Record items checked by portfolio sync" -- automation/state.json
  git push --quiet origin main
  echo "recorded skipped/waiting repos on main"
else
  git checkout --quiet -B "$BRANCH"
  git commit --quiet -am "Update portfolio and resume" -m "$(cat "$SUMMARY")"
  git push --quiet --force origin "$BRANCH"
  gh pr create -R "$REPO" --base main --head "$BRANCH" \
    --title "Update portfolio and resume" \
    --body "$(cat "$SUMMARY")

Claude wrote these from your READMEs and GitHub work. Check the wording and facts, edit on this branch if needed, then merge to publish. GitHub rebuilds \`resume.pdf\` on this branch in a minute or two."
  git checkout --quiet main
fi

echo "$today" > "$STAMP"
echo "done"
