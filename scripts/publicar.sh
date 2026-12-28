#!/usr/bin/env bash
# Comprueba el DMG final de MachBox y, con --publicar, crea el release.
#   ./scripts/publicar.sh <versión> <carpeta con el DMG> <notas.md> [--publicar]
set -euo pipefail

REPO="Issen-Software-Group/MachBox-CICD-RELEASE"
EQUIPO="D7V3TP96W4"
IDENTIFICADOR="com.issensoftware.machbox"

falla() { echo "ERROR: $1" >&2; exit 1; }
[ $# -ge 3 ] || { sed -n '3p' "$0" | cut -c5-; exit 2; }
VERSION="${1#v}"; CARPETA="$2"; NOTAS="$3"; MODO="${4:-}"
[[ -z "$MODO" || "$MODO" == --publicar ]] || falla "Opción desconocida: $MODO"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]] || falla "Versión no válida: $VERSION"
[ -s "$NOTAS" ] || falla "Faltan las notas de la versión"
if grep -qE '<(Novedad|Arreglo|Límite conocido|Si se puede)' "$NOTAS"; then falla "Las notas todavía tienen partes sin completar"; fi
if grep -qiE 'github\.com/Issen-Software-Group/MachBox([^-]|$)' "$NOTAS"; then falla "Las notas enlazan al repositorio privado"; fi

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
echo "Versión: $VERSION"
echo "Archivo: $NOMBRE"
echo "SHA-256: $SHA"
[ "$MODO" = --publicar ] || { echo "Comprobado, sin publicar. Repite con --publicar cuando el dueño lo apruebe."; exit 0; }

gh release view "v$VERSION" -R "$REPO" >/dev/null 2>&1 && falla "La versión v$VERSION ya está publicada"
SALIDA="$(mktemp -d)"
cp "$DMG" "$SALIDA/$NOMBRE"
{ cat "$NOTAS"; printf '\n\n---\n\nSHA-256 de `%s`:\n\n```\n%s\n```\n' "$NOMBRE" "$SHA"; } > "$SALIDA/notas.md"
OPC=(); [[ "$VERSION" == *-* ]] && OPC+=(--prerelease)
gh release create "v$VERSION" "$SALIDA/$NOMBRE" -R "$REPO" --target main --title "MachBox $VERSION" --notes-file "$SALIDA/notas.md" ${OPC[@]+"${OPC[@]}"}
