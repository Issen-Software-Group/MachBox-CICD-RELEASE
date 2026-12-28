#!/usr/bin/env bash
# Comprueba el DMG final de MachBox y, con --borrador, lo sube a un borrador que publica el dueño.
#   ./scripts/publicar.sh <versión> <carpeta con el DMG> <notas.en.md> <notas.es.md> [--borrador]
set -euo pipefail

REPO="Issen-Software-Group/MachBox-CICD-RELEASE"
EQUIPO="D7V3TP96W4"
IDENTIFICADOR="com.issensoftware.machbox"

falla() { echo "ERROR: $1" >&2; exit 1; }
[ $# -ge 4 ] || { sed -n '3p' "$0" | cut -c5-; exit 2; }
VERSION="${1#v}"; CARPETA="$2"; NOTAS_EN="$3"; NOTAS_ES="$4"; MODO="${5:-}"
[[ -z "$MODO" || "$MODO" == --borrador ]] || falla "Opción desconocida: $MODO"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]] || falla "Versión no válida: $VERSION"
for n in "$NOTAS_EN" "$NOTAS_ES"; do
  [ -s "$n" ] || falla "Faltan las notas: $n"
  if grep -qE '<[A-ZÁÉÍÓÚ][^>]*>' "$n"; then falla "$n todavía tiene partes sin completar"; fi
  if grep -qiE 'github\.com/Issen-Software-Group/MachBox([^-]|$)' "$n"; then falla "$n enlaza al repositorio privado"; fi
done

DMGS=()
while IFS= read -r f; do DMGS+=("$f"); done < <(find "$CARPETA" -type f -name '*.dmg')
[ "${#DMGS[@]}" -eq 1 ] || falla "La carpeta debe tener exactamente un DMG; hay ${#DMGS[@]}"
DMG="${DMGS[0]}"

suma() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | awk '{print $1}'; }
SHA="$(suma "$DMG")"

# Si está la lista de sumas (ver AGENTS.md), el DMG tiene que coincidir.
LISTA="$(find "$CARPETA" -type f -name 'SHA256SUMS*' | head -1)"
if [ -n "$LISTA" ]; then
  grep -q "^$SHA " "$LISTA" || falla "El DMG no coincide con $(basename "$LISTA")"
  echo "OK  Coincide con la suma del repositorio privado"
fi

if [ "$(uname)" = Darwin ]; then
  codesign --verify --strict "$DMG" || falla "La firma del DMG no es válida"
  xcrun stapler validate "$DMG" >/dev/null || falla "El DMG no tiene el comprobante de notarización"
  spctl -a -t open --context context:primary-signature "$DMG" || falla "Gatekeeper rechaza el DMG"
  MONTAJE="$(mktemp -d)"
  trap 'hdiutil detach "$MONTAJE" -quiet 2>/dev/null || true; rmdir "$MONTAJE" 2>/dev/null || true' EXIT
  hdiutil attach "$DMG" -nobrowse -readonly -quiet -mountpoint "$MONTAJE"
  APP="$MONTAJE/MachBox.app"
  [ -d "$APP" ] || falla "El DMG no contiene MachBox.app"
  codesign --verify --deep --strict "$APP" || falla "La firma de la app no es válida"
  DATOS="$(codesign -dvv "$APP" 2>&1)"
  grep -qx "TeamIdentifier=$EQUIPO" <<<"$DATOS" || falla "La app no está firmada por el equipo $EQUIPO"
  grep -qx "Identifier=$IDENTIFICADOR" <<<"$DATOS" || falla "La app no tiene el identificador $IDENTIFICADOR"
  grep -q '^Authority=Developer ID Application' <<<"$DATOS" || falla "La app no usa un certificado Developer ID"
  REAL="$(plutil -extract CFBundleShortVersionString raw -o - "$APP/Contents/Info.plist")"
  [ "$REAL" = "$VERSION" ] || falla "La app dice ser $REAL, no $VERSION"
  echo "OK  Firma, notarización, equipo y versión"
else
  [ -n "$LISTA" ] || falla "Fuera de un Mac no se puede revisar la firma: hace falta SHA256SUMS.txt (ver AGENTS.md)"
  echo "AVISO  Fuera de un Mac no se revisó la firma, solo las sumas"
fi

NOMBRE="MachBox-$VERSION-macOS-AppleSilicon.dmg"

# La app busca sus actualizaciones en appcast.xml, que viene hecho y firmado del repositorio privado.
APPCAST="$(find "$CARPETA" -type f -name appcast.xml | head -1)"
if [ -n "$APPCAST" ]; then
  grep -qF "https://github.com/$REPO/releases/download/v$VERSION/$NOMBRE" "$APPCAST" || falla "appcast.xml no apunta a $NOMBRE"
  grep -q 'sparkle:edSignature="[^"]' "$APPCAST" || falla "appcast.xml no lleva la firma del DMG"
  grep -q "length=\"$(wc -c < "$DMG" | tr -d ' ')\"" "$APPCAST" || falla "appcast.xml no corresponde a este DMG: el tamaño es otro"
  echo "OK  appcast.xml corresponde a esta versión"
elif [[ "$VERSION" != *-* ]]; then
  falla "Falta appcast.xml: sin él, la app no encuentra actualizaciones"
fi

echo "Versión: $VERSION"
echo "Archivo: $NOMBRE"
echo "SHA-256: $SHA"

SALIDA="$(mktemp -d)"
cp "$DMG" "$SALIDA/$NOMBRE"
MANIFIESTO="$(dirname "$0")/manifiesto.py"
python3 "$MANIFIESTO" crear "$VERSION" "$SALIDA/$NOMBRE" "$NOTAS_EN" "$NOTAS_ES" "$SALIDA/release-manifest.json"
python3 "$MANIFIESTO" comprobar "$VERSION" "$SALIDA"
{
  cat "$NOTAS_EN"
  printf '\n\n---\n\nSHA-256 of `%s`:\n\n```\n%s\n```\n\n' "$NOMBRE" "$SHA"
  printf '<details>\n<summary><b>Español</b></summary>\n\n'
  cat "$NOTAS_ES"
  printf '\n\n</details>\n'
} > "$SALIDA/notas.md"
ARCHIVOS=("$SALIDA/$NOMBRE" "$SALIDA/release-manifest.json")
if [ -n "$APPCAST" ]; then cp "$APPCAST" "$SALIDA/appcast.xml"; ARCHIVOS+=("$SALIDA/appcast.xml"); fi
echo "Listo en: $SALIDA"
[ "$MODO" = --borrador ] || { echo "Comprobado, sin subir nada. Repite con --borrador cuando el dueño lo apruebe."; exit 0; }

gh release view "v$VERSION" -R "$REPO" >/dev/null 2>&1 && falla "Ya existe un release o borrador v$VERSION"
OPC=(); [[ "$VERSION" == *-* ]] && OPC+=(--prerelease)
gh release create "v$VERSION" "${ARCHIVOS[@]}" -R "$REPO" --draft --target main --title "MachBox $VERSION" --notes-file "$SALIDA/notas.md" ${OPC[@]+"${OPC[@]}"}
echo "Borrador creado. El dueño lo revisa en Releases y pulsa Publish release."
