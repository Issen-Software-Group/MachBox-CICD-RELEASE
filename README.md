<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
  <img alt="MachBox: every Mac app in its own box" src=".github/assets/banner-light.svg" width="100%">
</picture>

<br>

<a href="https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/download-dark.svg">
    <img alt="Download MachBox" src=".github/assets/download-light.svg" width="300">
  </picture>
</a>

<br>

For Macs with **Apple silicon** and **macOS 26 or later**

[![Latest version](https://img.shields.io/github/v/release/Issen-Software-Group/MachBox-CICD-RELEASE?style=for-the-badge&label=version&color=1B1D3A)](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest)
[![Signed and notarized](https://img.shields.io/badge/Apple-signed_and_notarized-1B1D3A?style=for-the-badge&logo=apple&logoColor=white)](#check-your-download)
[![Languages](https://img.shields.io/badge/languages-14-1B1D3A?style=for-the-badge)](#questions)

**[Install](#install)** ·
**[What it does](#what-it-does)** ·
**[What works today](#what-works-today)** ·
**[Questions](#questions)** ·
**[Get help](#get-help)** ·
**[Español](#español)**

</div>

> [!NOTE]
> **The first public version is not out yet.** To know when it is, click **Watch › Custom › Releases** at the top of this page.

---

## Install

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/install-dark.svg">
  <img alt="Three steps: download the DMG, drag MachBox to Applications, open it and approve what it asks for" src=".github/assets/install-light.svg" width="100%">
</picture>

1. **Download.** Open the [latest version](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest) and, under **Assets**, click the file that ends in **`.dmg`**. You do not need the other files.
2. **Drag.** Open the file you downloaded and drag MachBox to **Applications**.
3. **Open.** Open MachBox from Applications. It asks for two things:
   - **Its helper**, which moves what needs administrator rights. Approve it in **System Settings › General › Login Items & Extensions**.
   - **Full Disk Access**, to find what each app leaves on your Mac. Turn it on in **System Settings › Privacy & Security**.

> [!IMPORTANT]
> MachBox is new and moves real apps and data. **Make a Time Machine backup first**, and start with an app you can reinstall. Do not box iLok if you depend on it for work today.

## What it does

A Mac app leaves data in your Library, services that start with the Mac, plug-ins in shared folders and installer receipts. Dragging it to the Trash leaves most of that behind. **MachBox gathers all of it into a box.**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/box-dark.svg">
  <img alt="A box when it is on, off and erased. Projects in your folders never move." src=".github/assets/box-light.svg" width="100%">
</picture>

| | |
|---|---|
| **Boxes** | Put in an app you already have, or install one from a DMG, ZIP, PKG or app file. |
| **Spaces** | Group boxes, such as a DAW with its plug-ins, and turn them on and off together. |
| **Saved states** | Save how an app is now and return to it later. |
| **Complete erase** | Remove the app with its data, services and receipts. MachBox first shows the files that look like yours. |
| **Apps stay intact** | MachBox does not modify or re-sign them. |

<table>
<tr>
<td width="50%" valign="top"><img alt="A box for Ableton Live, with the iLok box it needs, saved states and protection levels" src=".github/assets/screenshot-box.jpg"></td>
<td width="50%" valign="top"><img alt="A space with the Ableton Live, REAPER and iLok boxes" src=".github/assets/screenshot-space.jpg"></td>
</tr>
<tr>
<td align="center"><sub><b>A box</b>: what it needs, its saved states and its protection</sub></td>
<td align="center"><sub><b>A space</b>: several boxes, one switch</sub></td>
</tr>
</table>

## What works today

| Protection level | What it is for | Status |
|---|---|---|
| **Normal** | Keeping apps you trust together, and turning them on, off or erasing them | ✅ Available |
| **Strict** | Stopping an app from reading or changing files that are not its own | ❌ Not available. It needs a permission from Apple, already requested |
| **Isolated Mac** | Opening software you do not know in a separate virtual Mac | ⚠️ Included but **not proven**. Do not rely on it with real malware |

The [notes of each version](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases) say what was tested and what was not.

> [!WARNING]
> **MachBox does not protect you from malware.** It organizes apps you trust. An app in a box runs with your own permissions.

## Questions

<details>
<summary><b>Will it run on my Mac?</b></summary>
<br>

Open the Apple menu › **About This Mac**. You need a chip whose name starts with **Apple**, such as Apple M1, and macOS 26 or later. MachBox does not run on Intel Macs.

</details>

<details>
<summary><b>Which apps does it not accept?</b></summary>
<br>

Apps that only run on Intel, and apps with kernel extensions. MachBox tells you why before changing anything.

</details>

<details>
<summary><b>How do I update?</b></summary>
<br>

MachBox tells you when there is a new version and installs it if you approve. You can also download it from here and drag it to **Applications**, replacing the old one. Your boxes are kept outside the app.

</details>

<details>
<summary><b>How do I uninstall it?</b></summary>
<br>

Take out or erase every box first, because your apps are inside. Then, in Terminal:

```bash
sudo /Applications/MachBox.app/Contents/Resources/desinstalar.sh
```

</details>

<details>
<summary><b>Which languages does it have?</b></summary>
<br>

English, Spanish, German, French, Italian, Brazilian Portuguese, Russian, Polish, Czech, Turkish, Japanese, Korean, and Simplified and Traditional Chinese. It follows the language of your Mac. Native speakers have not reviewed the translations yet: if you see a mistake, tell us.

</details>

<details>
<summary><b>Where is the source code?</b></summary>
<br>

MachBox is closed source. This repository only holds the downloads, their notes and the reports.

</details>

## Check your download

macOS checks Apple's signature when you open MachBox. If you also want to check the file yourself, compare this with the SHA-256 in the notes of that version:

```bash
shasum -a 256 ~/Downloads/MachBox-*-macOS-AppleSilicon.dmg
```

## Get help

- **Something does not work, or you have an idea:** [open an issue](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/issues/new/choose), in English or Spanish. Issues are public: leave out personal data, serial numbers and licenses.
- **A security problem:** follow [SECURITY.md](SECURITY.md). Do not post it in an issue.
- **Anything private:** write to [contactus@issensoftware.com](mailto:contactus@issensoftware.com).

---

## Español

MachBox guarda cada app de tu Mac, y todo lo que reparte por el sistema, en una caja que puedes encender, apagar o borrar entera. Necesitas un Mac con **Apple silicon** y **macOS 26 o posterior**.

1. **Descarga.** Abre la [última versión](https://github.com/Issen-Software-Group/MachBox-CICD-RELEASE/releases/latest) y, en **Assets**, pulsa el archivo que termina en **`.dmg`**. No necesitas los demás.
2. **Arrastra.** Abre el archivo y arrastra MachBox a **Aplicaciones**.
3. **Abre.** Abre MachBox desde Aplicaciones. Aprueba su servicio auxiliar en **Ajustes del Sistema › General › Ítems de inicio y extensiones**, y dale **Acceso total al disco** en **Privacidad y seguridad**.

Antes, **haz una copia con Time Machine** y empieza con una app que puedas reinstalar. MachBox no protege contra software malicioso. Las notas de cada versión también están en español.

---

<div align="center">
<br>
<img alt="MachBox" src=".github/assets/logo.svg" width="72">
<p>Made by <a href="https://issensoftware.com">Issen Software Group</a> · <a href="mailto:contactus@issensoftware.com">contactus@issensoftware.com</a></p>
<sub>Copyright © 2026 Issen Software Group. All rights reserved. Proprietary software: you may install MachBox on your own Macs to evaluate it.<br>You may not redistribute, modify or reverse engineer it, except where the law allows it. MachBox is provided as is, without warranty.</sub>
</div>
