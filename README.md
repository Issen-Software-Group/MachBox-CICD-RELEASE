<div align="center">

# MachBox — Public Releases

**Every Mac app in its own box.**<br>
Turn an app off and it disappears from your Mac. Turn it on and it continues where it was.

[![Latest version](https://img.shields.io/github/v/release/Issen-Software-Group/MachBox-CICD-RELEASE?include_prereleases&label=Latest%20version&color=1B1D3A)](../../releases)
[![Platform](https://img.shields.io/badge/macOS-26%20or%20later-16a34a)](#requirements)
[![Architecture](https://img.shields.io/badge/Apple%20silicon-only-ea580c)](#requirements)
[![Status](https://img.shields.io/badge/Status-Beta-FF9F2E)](#before-you-use-it)
[![License](https://img.shields.io/badge/License-Proprietary-64748b)](#license)

**A product of [Issen Software Group](https://issensoftware.com)**

</div>

---

## Download

👉 **[Download MachBox from Releases](../../releases)**

This repository holds only the installers. It contains no source code.

---

## What it does

A Mac app leaves data in your Library, services that start with the Mac, plug-ins in shared folders and installer receipts. Dragging it to the Trash leaves most of that behind.

MachBox gathers all of it into a **box** that you can turn on, turn off or erase as one piece. The projects you saved in your own folders stay where they are.

- **Boxes**: put in an app you already have, or install one from a DMG, ZIP, PKG or app file.
- **Spaces**: group boxes, such as a DAW with its plug-ins, and switch them together.
- **Saved states**: save how an app is now and return to it later.
- **Complete erase**: remove the app with its data, services and receipts. MachBox first shows the files that look like yours.
- **Apps stay intact**: MachBox does not modify or re-sign them.

### What works today

| Protection level | What it is for | Status |
|---|---|---|
| **Normal** | Keeping apps you trust together, and turning them on, off or erasing them | Available |
| **Strict** | Stopping an app from reading or changing files that are not its own | Not available. It needs a permission from Apple, already requested |
| **Isolated Mac** | Opening software you do not know in a separate virtual Mac | Included but **not proven**. Do not rely on it with real malware |

MachBox does not accept apps that only run on Intel or apps with kernel extensions. The notes of each version say what was tested and what was not.

---

## Requirements

- A Mac with **Apple silicon**
- **macOS 26** or later

## Install

1. Download `MachBox-<version>-macOS-AppleSilicon.dmg`, open it and drag MachBox to **Applications**.
2. Open MachBox and turn on its helper when it asks. macOS asks you to approve it in **System Settings › General › Login Items & Extensions**.
3. Give MachBox **Full Disk Access** when it asks.

## Before you use it

> [!IMPORTANT]
> MachBox is a beta that moves real apps and data. **Make a Time Machine backup first** and start with an app you can reinstall. Do not box iLok if you depend on it for work today.

> [!WARNING]
> **MachBox does not protect you from malware.** It organizes apps you trust. An app in a box runs with your own permissions.

## Updates

Download the new version from [Releases](../../releases) and drag it to **Applications**, replacing the old one. Your boxes are kept outside the app. If a version needs anything else, its notes say so.

## Uninstall

Take out or erase every box first, because your apps are inside. Then, in Terminal:

```bash
sudo /Applications/MachBox.app/Contents/Resources/desinstalar.sh
```

---

## Check your download

Every version published here is signed with an Apple Developer ID and notarized by Apple. Compare the SHA-256 with the one in the release notes or in `release-manifest.json`:

```bash
shasum -a 256 MachBox-*-macOS-AppleSilicon.dmg
```

## Problems and suggestions

Open an [issue](../../issues/new/choose). English and Spanish are both fine. Issues are public: do not include personal data, serial numbers or licenses. For a security problem, see [SECURITY.md](SECURITY.md). For anything else private, write to [contactus@issensoftware.com](mailto:contactus@issensoftware.com).

## License

Proprietary software. You may install MachBox on your own Macs to evaluate it. You may not redistribute, modify or reverse engineer it, except where the law allows it. MachBox is provided as is, without warranty.

<div align="center">
<sub>Copyright © 2026 <b>Issen Software Group</b>. All rights reserved.</sub>
</div>
