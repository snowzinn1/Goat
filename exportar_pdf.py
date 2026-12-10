#!/usr/bin/env python3
"""Exporta o código Swift do Goat. Execute python3 exportar_pdf.py [--incluir-testes]."""

import argparse
import os
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

try:
    from reportlab.lib.colors import HexColor
    from reportlab.lib.pagesizes import A4
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont
    from reportlab.pdfgen.canvas import Canvas
except ModuleNotFoundError:
    # No Mac com Codex, aproveita o Python que já inclui o ReportLab.
    python = Path.home() / ".cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python3"
    if python.is_file() and not python.samefile(sys.executable):
        os.execv(str(python), [str(python), *sys.argv])
    sys.exit("Instale o ReportLab com python3 -m pip install reportlab e execute novamente.")

ROOT = Path(__file__).resolve().parent
WIDTH, HEIGHT = A4
MARGIN, CODE_X, SIZE, LEADING = 32, 62, 8.5, 11.5
TOP = HEIGHT - 91
ROWS = int((TOP - 50) // LEADING) + 1


def source_pages(path):
    """Quebra linhas longas sem eliminar caracteres, espaços ou linhas em branco."""
    columns = int((WIDTH - MARGIN - CODE_X) / pdfmetrics.stringWidth("M", "Mono", SIZE))
    rows = []
    lines = path.read_text(encoding="utf-8").splitlines() or [""]
    for number, line in enumerate(lines, 1):
        line = line.expandtabs(4)
        for offset in range(0, max(1, len(line)), columns):
            rows.append((number if offset == 0 else None, line[offset:offset + columns]))
    return [rows[i:i + ROWS] for i in range(0, len(rows), ROWS)]


def draw_page(pdf, path, rows, part, count):
    pdf.setFillColor(HexColor("#182C38"))
    pdf.setFont("Helvetica-Bold", 16)
    pdf.drawString(MARGIN, HEIGHT - 39, path.name)
    pdf.setFont("Helvetica", 9)
    pdf.setFillColor(HexColor("#516470"))
    pdf.drawString(MARGIN, HEIGHT - 55, path.parent.relative_to(ROOT).as_posix())
    pdf.drawRightString(WIDTH - MARGIN, HEIGHT - 39, f"{part} / {count}")
    pdf.setStrokeColor(HexColor("#F85700"))
    pdf.setLineWidth(1.3)
    pdf.line(MARGIN, HEIGHT - 68, WIDTH - MARGIN, HEIGHT - 68)

    for index, (number, text) in enumerate(rows):
        y = TOP - index * LEADING
        if number is not None:
            pdf.setFont("Mono", 7)
            pdf.setFillColor(HexColor("#75838D"))
            pdf.drawRightString(CODE_X - 10, y, str(number))
        pdf.setFont("Mono", SIZE)
        pdf.setFillColor(HexColor("#142936"))
        pdf.drawString(CODE_X, y, text)

    pdf.setStrokeColor(HexColor("#D6DFE3"))
    pdf.setLineWidth(0.5)
    pdf.line(MARGIN, 39, WIDTH - MARGIN, 39)
    pdf.setFillColor(HexColor("#516470"))
    pdf.setFont("Helvetica", 8.5)
    pdf.drawString(MARGIN, 24, "Goat  /  Código-fonte Swift")
    pdf.drawRightString(WIDTH - MARGIN, 24, f"Página {pdf.getPageNumber()}")
    pdf.showPage()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--incluir-testes", action="store_true", help="Acrescenta os arquivos de GoatTests.")
    args = parser.parse_args()
    folders = ["Goat", "GoatTests"] if args.incluir_testes else ["Goat"]
    files = [p for folder in folders for p in sorted((ROOT / folder).rglob("*.swift")) if p.is_file()]
    if not files:
        sys.exit("Nenhum arquivo Swift encontrado. Coloque o script na raiz do projeto Goat.")

    pdfmetrics.registerFont(TTFont("Mono", "/System/Library/Fonts/Menlo.ttc"))
    filename = "codigo_goat_com_testes.pdf" if args.incluir_testes else "codigo_goat.pdf"
    output = ROOT / "output" / "pdf" / filename
    output.parent.mkdir(parents=True, exist_ok=True)
    # Só substitui o PDF anterior depois de concluir a nova exportação.
    with TemporaryDirectory(dir=output.parent) as folder:
        temp = Path(folder) / filename
        pdf = Canvas(str(temp), pagesize=A4, pageCompression=1)
        pdf.setTitle("Goat — Código-fonte Swift")
        pdf.showOutline()
        for path in files:
            pages = source_pages(path)
            key = path.relative_to(ROOT).as_posix()
            pdf.bookmarkPage(key)
            pdf.addOutlineEntry(path.name, key)
            for part, rows in enumerate(pages, 1):
                draw_page(pdf, path, rows, part, len(pages))
        total = pdf.getPageNumber() - 1
        pdf.save()
        temp.replace(output)
    print(f"{len(files)} arquivos, {total} páginas. PDF gerado em {output}")


if __name__ == "__main__":
    main()
