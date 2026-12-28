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

## Limits

- <Real limit>

## Install

Download the `.dmg` file, open it and drag MachBox to Applications. Keep a Time Machine backup: MachBox moves apps and their files.

Found a problem? [Report it here](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/issues/new/choose).
````

## `notas.es.md`

````markdown
Necesita macOS 26 o posterior y un Mac con Apple silicon. Firmada por Issen Software Group y notarizada por Apple.

## Novedades

- <Novedad>

## Arreglos

- <Arreglo>

## Límites

- <Límite real>

## Instalar

Descarga el archivo `.dmg`, ábrelo y arrastra MachBox a Aplicaciones. Ten una copia con Time Machine: MachBox mueve apps y sus archivos.

¿Encontraste un problema? [Repórtalo aquí](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/issues/new/choose).
````
