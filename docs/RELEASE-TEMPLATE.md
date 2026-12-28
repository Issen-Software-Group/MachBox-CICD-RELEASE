# Plantilla de notas de versión

Cada versión lleva las notas en inglés y en español, en dos archivos. Copia cada bloque a su archivo, complétalo y borra las secciones que no apliquen. `publicar.sh` une los dos y agrega el SHA-256.

No cambies los títulos `New`, `Fixes`, `Novedades` y `Arreglos`: esas secciones pasan a `release-manifest.json`. Hace falta al menos una en cada idioma.

## `notas.en.md`

````markdown
Needs macOS 26 or later on a Mac with Apple silicon. Signed by Issen Software Group and notarized by Apple.

## New

- <Highlight>

## Fixes

- <Fix>

## Before you use it

**Make a Time Machine backup.** MachBox moves real apps and data. Start with an app you can reinstall.

**Do not use it to try something suspicious.** An app in a box runs with your own permissions.

## Install or update

1. Download the `.dmg`, open it and drag MachBox to **Applications**.
2. Open MachBox and turn on its helper when it asks.
3. Give it **Full Disk Access** when it asks.

<Say whether it installs over the previous version. If not, explain what to do with the boxes.>

## What works and what does not

- <What was tested, and where>
- <Known limit, or what was not tested>
````

## `notas.es.md`

````markdown
Necesita macOS 26 o posterior y un Mac con Apple silicon. Firmada por Issen Software Group y notarizada por Apple.

## Novedades

- <Novedad>

## Arreglos

- <Arreglo>

## Antes de usarla

**Haz una copia con Time Machine.** MachBox mueve apps y datos reales. Empieza con una app que puedas reinstalar.

**No la uses para probar algo sospechoso.** Una app en su caja corre con tus mismos permisos.

## Instalar o actualizar

1. Descarga el archivo `.dmg`, ábrelo y arrastra MachBox a **Aplicaciones**.
2. Abre MachBox y activa su servicio auxiliar cuando lo pida.
3. Dale **Acceso total al disco** cuando lo pida.

<Di si se puede instalar encima de la versión anterior. Si no, explica qué hacer con las cajas.>

## Qué funciona y qué no

- <Qué se probó y dónde>
- <Límite conocido, o qué no se probó>
````
