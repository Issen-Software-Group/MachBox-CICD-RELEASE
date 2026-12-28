<div align="center">

<img alt="" src=".github/assets/logo.svg" width="148">

# MachBox

Keep each Mac app, and everything it installs, in a box you can switch off.

<a href="https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest"><img alt="Download for Mac" src=".github/assets/download.svg" width="230"></a>

<sub>macOS 26 or later · Apple silicon · <a href="README.es.md">Leer en español</a></sub>

</div>

> [!NOTE]
> The first public version is not out yet. Click **Watch › Custom › Releases** above to hear about it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/box-dark.svg">
  <img alt="On: the app works as usual. Off: it is put away with its files. Erased: its files go with it." src=".github/assets/box-light.svg" width="100%">
</picture>

Mac apps leave files all over the system, and dragging one to the Trash doesn't remove them. MachBox finds those files and keeps them together with the app. Switch the box off when you don't need it, or erase it and the whole lot goes. Documents you saved in your own folders aren't touched.

You can also group several boxes and switch them together, or save how an app is set up now and go back to it later.

## Install

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/install-dark.svg">
  <img alt="Download the DMG, drag MachBox to Applications and open it" src=".github/assets/install-light.svg" width="100%">
</picture>

1. Go to the [latest version](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest) and download the `.dmg` file.
2. Open it and drag MachBox to Applications.
3. Open MachBox. It will ask you to turn on its helper and to give it Full Disk Access. It needs both to move an app's files.

Back up your Mac with Time Machine before you start, and try it first with an app you could easily reinstall.

## Good to know

- MachBox isn't an antivirus. An app in a box can still do anything you can do on your Mac.
- The Strict level doesn't work yet. We're waiting for a permission from Apple.
- The isolated Mac, a separate virtual Mac, is included but we haven't been able to test it on a real one.
- Intel-only apps and apps with kernel extensions aren't supported.

The [release notes](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases) list what we tested in each version.

## Update or uninstall

MachBox tells you when there's a new version. You can also download it here and replace the old one in Applications; your boxes stay as they are.

To uninstall it, first take your apps out of their boxes. Then run this in Terminal:

```bash
sudo /Applications/MachBox.app/Contents/Resources/desinstalar.sh
```

## Help

[Open an issue](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/issues/new/choose) if something goes wrong or you have an idea. They're public, so leave out anything personal. For security problems or anything private, write to [contactus@issensoftware.com](mailto:contactus@issensoftware.com).

<br>

<div align="center">
<sub>© 2026 <a href="https://issensoftware.com">Issen Software Group</a>. All rights reserved. MachBox is proprietary software.</sub>
</div>
