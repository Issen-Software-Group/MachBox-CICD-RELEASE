<div align="center">

<img alt="" src=".github/assets/logo.svg" width="148">

# MachBox

Guarda cada app de tu Mac, con todo lo que instala, en una caja que puedes apagar.

**[Descargar para Mac](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest)**

<sub>macOS 26 o posterior · Apple silicon · <a href="README.md">Read in English</a></sub>

</div>

> [!NOTE]
> La primera versión pública todavía no ha salido. Pulsa **Watch › Custom › Releases** arriba para enterarte.

Las apps de Mac dejan archivos por todo el sistema, y arrastrarlas a la Papelera no los quita. MachBox los encuentra y los guarda junto con la app. Apaga la caja cuando no la necesites, o bórrala y se va todo. Los documentos que guardaste en tus carpetas no se tocan.

También puedes agrupar varias cajas para encenderlas y apagarlas a la vez, o guardar cómo está una app ahora y volver a ese punto después.

## Instalar

1. Entra a la [última versión](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest) y descarga el archivo `.dmg`.
2. Ábrelo y arrastra MachBox a Aplicaciones.
3. Abre MachBox. Te pedirá activar su servicio auxiliar y darle Acceso total al disco. Necesita las dos cosas para mover los archivos de una app.

MachBox mueve apps y sus archivos, así que ten una copia con Time Machine.

## Conviene saber

- MachBox es gratis solo para uso no comercial. Si hay dinero de por medio, como en un trabajo pagado o un negocio, escribe antes a [contactus@issensoftware.com](mailto:contactus@issensoftware.com).
- MachBox no es un antivirus. Una app en su caja puede hacer lo mismo que tú en tu Mac.
- El nivel Estricto todavía no está disponible, y no formará parte del uso gratis.
- No admite apps solo para Intel ni con extensiones de kernel.

## Actualizar o desinstalar

MachBox te avisa cuando hay una versión nueva. También puedes descargarla aquí y reemplazar la anterior en Aplicaciones; tus cajas se quedan como están.

Para desinstalarlo, saca primero tus apps de sus cajas. Después ejecuta esto en la Terminal:

```bash
sudo /Applications/MachBox.app/Contents/Resources/desinstalar.sh
```

## Ayuda

[Abre un reporte](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/issues/new/choose) si algo falla o tienes una idea. Son públicos, así que no pongas nada personal. Para problemas de seguridad o algo privado, escribe a [contactus@issensoftware.com](mailto:contactus@issensoftware.com).

<br>

<div align="center">
<sub>© 2026 <a href="https://issensoftware.com">Issen Software Group</a>. Todos los derechos reservados. MachBox es software propietario.<br>Este repositorio es solo para descargas y reportes. No lo clones ni hagas un fork.</sub>
</div>
