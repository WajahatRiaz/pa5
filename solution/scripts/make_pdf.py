"""
Render results.md to results.pdf with the same text, tables and figures.

    python scripts/make_pdf.py [results.md] [results.pdf]

Markdown -> standalone HTML (tables, fenced code, footnotes) -> headless Chrome "print to PDF".
Figure paths in the Markdown are relative to the Markdown file and are inlined as data URIs, so the
PDF does not depend on the figures staying next to it.
"""
import base64
import json
import mimetypes
import pathlib
import re
import subprocess
import sys
import tempfile

import markdown

CHROME = next((p for p in ('/usr/local/bin/google-chrome', '/usr/bin/google-chrome',
                           '/usr/bin/chromium', '/usr/bin/chromium-browser')
               if pathlib.Path(p).exists()), None)

CSS = """
@page { size: A4; margin: 16mm 14mm; }
body { font-family: -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
       font-size: 10.5pt; line-height: 1.45; color: #111; }
h1 { font-size: 20pt; border-bottom: 2px solid #333; padding-bottom: 4px; }
h2 { font-size: 15pt; margin-top: 22px; border-bottom: 1px solid #bbb; padding-bottom: 3px; }
h3 { font-size: 12.5pt; margin-top: 18px; }
h4 { font-size: 11pt; margin-top: 14px; color: #1a4d80; }
code, pre { font-family: "DejaVu Sans Mono", Menlo, Consolas, monospace; }
code { font-size: 8.8pt; background: #f4f4f4; padding: 1px 3px; border-radius: 3px; }
pre { font-size: 8pt; background: #f7f7f7; border: 1px solid #e0e0e0; border-radius: 4px;
      padding: 7px 9px; overflow-x: auto; white-space: pre-wrap; word-break: break-word; }
pre code { background: none; padding: 0; font-size: inherit; }
table { border-collapse: collapse; width: 100%; margin: 9px 0; font-size: 8.6pt;
        page-break-inside: avoid; }
th, td { border: 1px solid #ccc; padding: 3px 6px; text-align: left; vertical-align: top; }
th { background: #eef2f6; font-weight: 600; }
tr:nth-child(even) td { background: #fafafa; }
img { max-width: 100%; display: block; margin: 10px auto; border: 1px solid #ddd; }
blockquote { border-left: 3px solid #ccc; margin-left: 0; padding-left: 10px; color: #444; }
em { color: #333; }
h2, h3, h4 { page-break-after: avoid; }
"""


def inline_images(html, base):
    def repl(m):
        src = m.group(2)
        if src.startswith(('http:', 'https:', 'data:')):
            return m.group(0)
        p = (base / src).resolve()
        if not p.exists():
            print('warning: missing image', p, file=sys.stderr)
            return m.group(0)
        mime = mimetypes.guess_type(p.name)[0] or 'image/png'
        data = base64.b64encode(p.read_bytes()).decode()
        return '{}data:{};base64,{}{}'.format(m.group(1), mime, data, m.group(3))
    return re.sub(r'(<img[^>]*\ssrc=")([^"]+)(")', repl, html)


def main():
    md_path = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else 'results.md').resolve()
    pdf_path = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else 'results.pdf').resolve()
    body = markdown.markdown(md_path.read_text(),
                             extensions=['tables', 'fenced_code', 'sane_lists', 'attr_list'])
    body = inline_images(body, md_path.parent)
    html = '<!doctype html><html><head><meta charset="utf-8"><style>{}</style></head>' \
           '<body>{}</body></html>'.format(CSS, body)

    with tempfile.TemporaryDirectory() as tmp:
        src = pathlib.Path(tmp) / 'results.html'
        src.write_text(html)
        if CHROME is None:
            raise SystemExit('no Chrome/Chromium found to print the PDF')
        subprocess.run([CHROME, '--headless', '--disable-gpu', '--no-sandbox',
                        '--no-pdf-header-footer', '--run-all-compositor-stages-before-draw',
                        '--virtual-time-budget=20000',
                        '--print-to-pdf=' + str(pdf_path), src.as_uri()],
                       check=True, capture_output=True)
    print('wrote', pdf_path, '({:,} bytes)'.format(pdf_path.stat().st_size))


if __name__ == '__main__':
    main()
