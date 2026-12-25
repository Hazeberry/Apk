#!/usr/bin/env bash
# Laedt Binaerdateien, die nicht im Repo liegen, aus dem Quell-Repository.
# Die Test-Samples (Office-Dateien) und die Tessdata-Sprachmodelle lassen sich
# nicht als Text uebernehmen; sie werden deshalb mit festgehaltenem Commit
# (9f5e109) aus Hazeberry/Tastatur- geladen.raw.githubusercontent.com nimmt
# auch einen feinen Token, falls das Quell-Repository einmal privat wird.
set -euo pipefail

SRC_COMMIT="9f5e109ca28e973ac8aaf5696173a378699f4ecd"
BASE="https://raw.githubusercontent.com/Hazeberry/Tastatur-/${SRC_COMMIT}"
AUTH_HEADER=()
if [ -n "${GH_TOKEN:-}" ]; then
  AUTH_HEADER=(-H "Authorization: Bearer ${GH_TOKEN}")
fi

FILES=(
  app/src/main/assets/tessdata/deu.traineddata
  app/src/main/assets/tessdata/eng.traineddata
  app/src/test/resources/samples/DateFormats.xls
  app/src/test/resources/samples/HeaderFooterUnicode.doc
  app/src/test/resources/samples/Password_Protected-hello.ppt
  app/src/test/resources/samples/SampleDoc.doc
  app/src/test/resources/samples/SampleSS.xls
  app/src/test/resources/samples/basic_test_ppt_file.ppt
  app/src/test/resources/samples/bla.encrypted.7z
  app/src/test/resources/samples/bug53475-password-is-pass.docx
  app/src/test/resources/samples/password.xls
  app/src/test/resources/samples/password_tika_binaryrc4.doc
  app/src/test/resources/samples/protect.xlsx
  app/src/test/resources/samples/protected_agile.docx
  app/src/test/resources/samples/quick.msg
  app/src/test/resources/samples/simple-table.doc
  app/src/test/resources/samples/with_textbox.ppt
)

for f in "${FILES[@]}"; do
  if [ -s "$f" ]; then
    echo "vorhanden: $f"
    continue
  fi
  mkdir -p "$(dirname "$f")"
  echo "lade $f"
  curl -fsSL --retry 3 "${AUTH_HEADER[@]}" -o "$f" "$BASE/$f"
done
