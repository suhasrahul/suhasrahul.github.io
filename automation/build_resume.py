"""Render resume/resume.md to resume.pdf with headless Chromium.

Usage: python automation/build_resume.py [--html-only]
"""

import argparse
import html
import re
import sys
from pathlib import Path

import markdown

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "resume" / "resume.md"
CSS = ROOT / "resume" / "resume.css"
OUT_HTML = ROOT / "resume" / "resume.html"
OUT_PDF = ROOT / "resume.pdf"

TITLE = "Suhas Rahul Sachidanandan — Resume (Computer Vision / ML)"

HEADER = f"""<div style="font-family: Arial, sans-serif; font-size: 7pt; color: #777;
  width: 100%; padding: 0 0.65in; margin-top: 0.15in;">{html.escape(TITLE)}</div>"""
FOOTER = """<div style="font-family: Arial, sans-serif; font-size: 7pt; color: #777;
  width: 100%; padding: 0 0.65in; margin-bottom: 0.15in; text-align: right;">
  Page <span class="pageNumber" style="font-size: 10pt; color: #111;"></span> of
  <span class="totalPages" style="font-size: 10pt; color: #111;"></span></div>"""


def render_html() -> str:
    text = SRC.read_text(encoding="utf-8")
    text = re.sub(r"<!--.*?-->\n?", "", text, flags=re.S)
    body = markdown.markdown(text, extensions=["sane_lists"])
    return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>{html.escape(TITLE)}</title>
<style>{CSS.read_text(encoding="utf-8")}</style></head>
<body>{body}</body></html>"""


def render_pdf(doc: str) -> None:
    from playwright.sync_api import sync_playwright

    with sync_playwright() as p:
        browser = p.chromium.launch()
        page = browser.new_page()
        page.set_content(doc, wait_until="load")
        page.pdf(
            path=str(OUT_PDF),
            format="Letter",
            print_background=True,
            prefer_css_page_size=True,
            display_header_footer=True,
            header_template=HEADER,
            footer_template=FOOTER,
        )
        browser.close()


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--html-only", action="store_true", help="write resume/resume.html and stop")
    args = ap.parse_args()

    doc = render_html()
    if args.html_only:
        OUT_HTML.write_text(doc, encoding="utf-8")
        print(f"wrote {OUT_HTML.relative_to(ROOT)}")
        return 0
    render_pdf(doc)
    print(f"wrote {OUT_PDF.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
