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

`.github/workflows/sync-projects.yml` runs every day at 7 AM Pacific (and on demand from the Actions tab). For each of my repos, public or private, that isn't in `automation/state.json` yet:

1. **README length check:** it needs at least 200 words of prose over 10 lines (code blocks, badges, images and headings don't count). Shorter READMEs are checked again the next day.
2. **Draft check:** Claude reads the README. If it is still a draft (placeholders, TODOs, empty sections), the repo is marked `waiting` and looked at again only when the README changes.
3. **Write-up:** otherwise Claude writes a portfolio card and a resume entry, `resume.pdf` is rebuilt, and a pull request opens for review. Nothing goes live until it's merged.

Private repos get a card without a "Repo" link. Keep a repo off the portfolio with the GitHub topic `not-portfolio`.

- Resume source: `resume/resume.md` (edit this, not the PDF; `build-resume.yml` rebuilds `resume.pdf` on every push that changes it).
- Secrets: `ANTHROPIC_API_KEY`, and `PORTFOLIO_GH_TOKEN` (fine-grained, read-only, all repositories) so private repos are seen.
- Run locally: `pip install -r automation/requirements.txt && GITHUB_TOKEN=$(gh auth token) python automation/sync_projects.py --dry-run`
