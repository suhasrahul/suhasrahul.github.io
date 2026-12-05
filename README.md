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

`.github/workflows/sync-projects.yml` runs every day (and on demand from the Actions tab). It looks for public repos under my account that aren't in `automation/state.json`, has Claude write a portfolio card and a resume entry for each from its README, rebuilds `resume.pdf`, and opens a pull request to review before anything goes live.

- Resume source: `resume/resume.md` (edit this, not the PDF; `build-resume.yml` rebuilds `resume.pdf` on every push that changes it).
- Keep a repo off the portfolio: add the GitHub topic `not-portfolio`.
- Run locally: `pip install -r automation/requirements.txt && python automation/sync_projects.py --dry-run`
