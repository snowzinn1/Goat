#!/usr/bin/env python3
from pathlib import Path
import html
import sys

ROOT = Path("Goat")
OUTPUT_TXT = Path("codigo_goat.txt")
OUTPUT_HTML = Path("codigo_goat.html")

swift_files = sorted(ROOT.rglob("*.swift"))

# 1) Texto corrido (.txt) com quebra de página (\f) opcional
use_page_break = "--quebra-pagina" in sys.argv
separator = "\n\f\n" if use_page_break else "\n\n" + ("=" * 80) + "\n\n"

txt_parts = []
for path in swift_files:
    code = path.read_text(encoding="utf-8").rstrip()
    txt_parts.append(f"{path.name}\n\n{code}")

OUTPUT_TXT.write_text(separator.join(txt_parts) + "\n", encoding="utf-8")
print(f"Gerado {OUTPUT_TXT} com {len(swift_files)} arquivos.")

# 2) Versão HTML pronta para imprimir/salvar como PDF (cada arquivo em uma página)
if "--html" in sys.argv:
    sections = []
    for path in swift_files:
        code = html.escape(path.read_text(encoding="utf-8").rstrip())
        sections.append(
            f"<section>"
            f"<h1>{html.escape(path.name)}</h1>"
            f"<pre><code>{code}</code></pre>"
            f"</section>"
        )

    doc = f"""<!doctype html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<title>Código-fonte — Goat</title>
<style>
  body {{ font-family: -apple-system, BlinkMacSystemFont, sans-serif; margin: 24px; }}
  section {{ page-break-after: always; break-after: page; }}
  section:last-child {{ page-break-after: auto; break-after: auto; }}
  h1 {{ font-size: 16pt; border-bottom: 1px solid #ccc; padding-bottom: 4px; margin-bottom: 12px; }}
  pre {{ font-family: ui-monospace, SFMono-Regular, Menlo, monospace; font-size: 9pt; white-space: pre-wrap; word-break: break-word; }}
</style>
</head>
<body>
{''.join(sections)}
</body>
</html>
"""
    OUTPUT_HTML.write_text(doc, encoding="utf-8")
    print(f"Gerado {OUTPUT_HTML} (abra no navegador e use Imprimir -> Salvar como PDF).")
