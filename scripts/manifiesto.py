#!/usr/bin/env python3
"""Crea y comprueba release-manifest.json, la ficha pública de cada versión.

  crear <versión> <dmg> <notas.en.md> <notas.es.md> <salida.json>
  comprobar <versión> <carpeta>   antes de subir: el DMG y el manifiesto coinciden
  publicado <versión>             después de publicar: lo que ve un usuario, sin cuenta

Usa el esquema 2, el mismo de los demás repositorios de releases.
"""
import hashlib
import json
import re
import sys
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

REPO = "Issen-Software-Group/MachBox-CICD-RELEASE"
NOMBRE = "release-manifest.json"
# Solo estas secciones de las notas pasan al manifiesto.
SECCIONES = {"en": ("New", "Fixes"), "es": ("Novedades", "Arreglos")}


def falla(texto):
    sys.exit(f"ERROR: {texto}")


def suma(ruta):
    h = hashlib.sha256()
    with open(ruta, "rb") as f:
        for trozo in iter(lambda: f.read(1 << 20), b""):
            h.update(trozo)
    return h.hexdigest()


def cambios(ruta, idioma):
    partes = re.split(r"^## +(.+?) *$", Path(ruta).read_text(encoding="utf-8"), flags=re.M)
    hallados = [f"### {t}\n{c.strip()}\n" for t, c in zip(partes[1::2], partes[2::2])
                if t in SECCIONES[idioma] and c.strip()]
    if not hallados:
        falla(f"{ruta} no tiene ninguna sección «## {'» o «## '.join(SECCIONES[idioma])}»")
    return "\n".join(hallados)


def crear(version, dmg, en, es, salida):
    dmg = Path(dmg)
    datos = {
        "schemaVersion": 2,
        "product": "machbox",
        "name": "MachBox",
        "version": version,
        "releasedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "channel": "beta" if "-" in version else "stable",
        "changelog": {"en": cambios(en, "en"), "es": cambios(es, "es")},
        "artifacts": [{
            "platform": "macos",
            "arch": "arm64",
            "kind": "dmg",
            "file": dmg.name,
            "size": dmg.stat().st_size,
            "sha256": suma(dmg),
            "minimumSystem": "26.0",
            "formats": ["app"],
        }],
        "install": {"macos": {
            "minimumSystem": "26.0",
            "teamId": "D7V3TP96W4",
            "requireNotarization": True,
            "bundleId": "com.issensoftware.machbox",
        }},
    }
    Path(salida).write_text(json.dumps(datos, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def archivo(datos, version):
    """Comprueba los campos y devuelve la ficha del único DMG."""
    if datos.get("schemaVersion") != 2 or datos.get("product") != "machbox":
        falla("el manifiesto no es de MachBox o no usa el esquema 2")
    if datos.get("version") != version:
        falla(f"el manifiesto dice {datos.get('version')}, no {version}")
    if not all(datos.get("changelog", {}).get(i) for i in SECCIONES):
        falla("faltan los cambios en inglés o en español")
    fichas = datos.get("artifacts") or []
    if [f.get("file") for f in fichas] != [f"MachBox-{version}-macOS-AppleSilicon.dmg"]:
        falla("el manifiesto debe describir solo el DMG de esta versión")
    return fichas[0]


def coincide(ficha, tamano, sha):
    if ficha["size"] != tamano or ficha["sha256"] != sha:
        falla(f"{ficha['file']} no coincide con el manifiesto")


def comprobar(version, carpeta):
    carpeta = Path(carpeta)
    ficha = archivo(json.loads((carpeta / NOMBRE).read_text(encoding="utf-8")), version)
    dmg = carpeta / ficha["file"]
    if not dmg.is_file():
        falla(f"falta {dmg.name}")
    coincide(ficha, dmg.stat().st_size, suma(dmg))
    print("OK  El manifiesto coincide con el DMG")


def publicado(version):
    base = f"https://github.com/{REPO}/releases"
    # latest omite las versiones preliminares: esas se miran por su tag.
    ruta = f"download/v{version}" if "-" in version else "latest/download"
    try:
        with urllib.request.urlopen(f"{base}/{ruta}/{NOMBRE}", timeout=60) as r:
            ficha = archivo(json.load(r), version)
        h, tamano = hashlib.sha256(), 0
        with urllib.request.urlopen(f"{base}/download/v{version}/{ficha['file']}", timeout=60) as r:
            for trozo in iter(lambda: r.read(1 << 20), b""):
                h.update(trozo)
                tamano += len(trozo)
    except urllib.error.URLError as e:
        falla(f"no se pudo descargar de {base}/{ruta}: {e}")
    coincide(ficha, tamano, h.hexdigest())
    print(f"OK  MachBox {version} se descarga y coincide con su manifiesto")


ORDENES = {"crear": (crear, 5), "comprobar": (comprobar, 2), "publicado": (publicado, 1)}
if __name__ == "__main__":
    orden, args = (sys.argv[1] if len(sys.argv) > 1 else ""), sys.argv[2:]
    if orden not in ORDENES or len(args) != ORDENES[orden][1]:
        sys.exit(__doc__)
    ORDENES[orden][0](*args)
