# Suhas Rahul Sachidanandan

Machine Learning Engineer focused on computer vision, on-device AI and agentic LLM systems. Based in the San Francisco Bay Area.

**Portfolio:** https://suhasrahul.github.io/

**Resume:** [resume.pdf](https://suhasrahul.github.io/resume.pdf)

## Links

- GitHub: https://github.com/suhasrahul
- LinkedIn: https://www.linkedin.com/in/suhasrahul

## About this repo

This is the source for my personal portfolio: a single static `index.html`, served by GitHub Pages from the `main` branch.

## Automatic project updates

A daily job on my Mac (`automation/run_daily.sh`, scheduled by launchd for 5 PM, or the next login or wake if missed) checks every repo of mine, public or private, that isn't in `automation/state.json` yet. It uses my existing `gh` and Claude Code logins, so there are no API keys.

1. **README length check:** it needs at least 200 words of prose over 10 lines (code blocks, badges, images and headings don't count). Shorter READMEs are checked again the next day.
2. **Draft check:** Claude reads the README. If it is still a draft (placeholders, TODOs, empty sections), the repo is marked `waiting` and looked at again only when the README changes.
3. **Write-up:** otherwise Claude writes a portfolio card and a resume entry and a pull request opens for review. GitHub rebuilds `resume.pdf` on that branch. Nothing goes live until it's merged.

**Work at a job** (`automation/sync_experience.py`, same daily run): my pull requests, issues and comments in a job's GitHub org (now `saayam-for-all`) are checked in two steps. Rules first: merged PRs, open non-draft PRs of 300+ changed lines, and write-ups of 300+ words; tiny or trivial PRs and status comments are ignored. Then Claude adds a bullet only for work that shows a new skill, owned feature or fix, or measurable impact and isn't already covered, at most 6 bullets per job. Jobs are listed in `JOBS` at the top of the script.

Private repos get a card without a "Repo" link. Keep a repo off the portfolio with the GitHub topic `not-portfolio`.

- Install / update the schedule: `automation/install_mac_schedule.sh` (remove with `--uninstall`). Log: `~/Library/Logs/portfolio-sync.log`
- Run now: `~/.portfolio-sync/run_daily.sh --force`
- Preview without changing anything: `python3 automation/sync_projects.py --dry-run`
- Resume source: `resume/resume.md` (edit this, not the PDF; `build-resume.yml` rebuilds `resume.pdf` on every push that changes it).
