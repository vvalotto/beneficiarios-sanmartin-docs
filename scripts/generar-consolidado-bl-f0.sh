#!/usr/bin/env bash
# Genera el documento consolidado de BL-F0 (derivado, no se edita a mano).
# Requiere: pandoc. Para PDF, además: LibreOffice (soffice).
# Uso: scripts/generar-consolidado-bl-f0.sh [directorio-salida]
set -euo pipefail
raiz="$(cd "$(dirname "$0")/.." && pwd)"
src="$raiz/01-funcional/bl-f0"
out="${1:-$raiz/build}"
mkdir -p "$out"
tmp="$(mktemp)"
{
  cat "$src/README.md"; echo
  for f in glosario servicios-expuestos integraciones mejoras-generales; do cat "$src/$f.md"; echo; done
  # fichas en el orden del documento original
  for f in $(grep -l '^orden_en_origen:' "$src"/items/*.md | while read -r x; do
               printf '%s %s\n' "$(grep '^orden_en_origen:' "$x" | awk '{print $2}')" "$x"; done | sort -n | cut -d' ' -f2); do
    sed '1,/^---$/{/^---$/!d};1,/^---$/d' "$f" | sed '1{/^---$/d}'; echo
  done
  cat "$src/observaciones.md"
} > "$tmp"
pandoc "$tmp" -f gfm -o "$out/bl-f0-consolidado.docx" --toc --metadata title="BL-F0 — Relevamiento funcional AS-IS"
if command -v soffice >/dev/null; then
  soffice --headless --convert-to pdf --outdir "$out" "$out/bl-f0-consolidado.docx" >/dev/null
fi
rm -f "$tmp"
echo "Generado en $out"
