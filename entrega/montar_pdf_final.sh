#!/usr/bin/env bash
set -euo pipefail

# Monta o PDF unificado: página 1 = folha de aprovação; páginas 2..N = artigo_final.pdf.
# IMPORTANTE (Assinatura digital Gov.br / ICP-Brasil):
#   Monte este PDF ANTES de colher as assinaturas digitais dos 3 membros da banca,
#   para que as assinaturas sejam aplicadas diretamente na página 1 do arquivo completo
#   (assinaturas incrementais PAdES) e permaneçam criptograficamente válidas.
#   Depois de assinado, NÃO recompile nem reprocessse o PDF.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

FOLHA_PDF="${1:-$SCRIPT_DIR/folha_aprovacao.pdf}"
ARTIGO_PDF="${2:-$ROOT_DIR/artigo_final_ifsc_abnt.pdf}"
SAIDA_PDF="${3:-$SCRIPT_DIR/TCC_Marilia_Stefenon_FINAL.pdf}"

if [[ ! -f "$FOLHA_PDF" ]]; then
  echo "ERRO: folha de aprovação não encontrada: $FOLHA_PDF" >&2
  exit 1
fi
if [[ ! -f "$ARTIGO_PDF" ]]; then
  echo "ERRO: artigo compilado não encontrado: $ARTIGO_PDF" >&2
  exit 1
fi

count_pages() {
  local pdf="$1"
  if command -v pdfinfo >/dev/null 2>&1; then
    pdfinfo "$pdf" | awk '/^Pages:/ {print $2}'
  else
    python3 -c 'import sys; from pypdf import PdfReader; print(len(PdfReader(sys.argv[1]).pages))' "$pdf"
  fi
}

FOLHA_PAGES="$(count_pages "$FOLHA_PDF")"
if [[ "$FOLHA_PAGES" != "1" ]]; then
  echo "ERRO: a folha de aprovação precisa ter exatamente 1 página (encontrado: $FOLHA_PAGES)." >&2
  exit 1
fi

if command -v qpdf >/dev/null 2>&1; then
  qpdf --empty --pages "$FOLHA_PDF" "$ARTIGO_PDF" -- "$SAIDA_PDF"
elif command -v pdfunite >/dev/null 2>&1; then
  pdfunite "$FOLHA_PDF" "$ARTIGO_PDF" "$SAIDA_PDF"
else
  python3 -c '
import sys
from pypdf import PdfWriter
writer = PdfWriter()
for p in sys.argv[1:3]:
    writer.append(p)
with open(sys.argv[3], "wb") as f:
    writer.write(f)
' "$FOLHA_PDF" "$ARTIGO_PDF" "$SAIDA_PDF"
fi

TOTAL_PAGES="$(count_pages "$SAIDA_PDF")"
FILE_SIZE="$(du -h "$SAIDA_PDF" | awk '{print $1}')"

echo "=== PDF UNIFICADO GERADO ==="
echo "Arquivo: $SAIDA_PDF"
echo "Total de páginas: $TOTAL_PAGES"
echo "Tamanho: $FILE_SIZE"
echo ""
echo "=== CONFERÊNCIA DE TEXTO DA PÁGINA 1 ==="
if command -v pdftotext >/dev/null 2>&1; then
  pdftotext -f 1 -l 1 "$SAIDA_PDF" -
else
  python3 -c 'import sys; from pypdf import PdfReader; print(PdfReader(sys.argv[1]).pages[0].extract_text())' "$SAIDA_PDF"
fi
echo ""
echo "Próximo passo: colher as 3 assinaturas digitais na página 1 deste PDF completo (sem reprocessar depois)."
echo "Após assinado: enviar ao orientador; o orientador envia para cst.si.gpb@ifsc.edu.br"
