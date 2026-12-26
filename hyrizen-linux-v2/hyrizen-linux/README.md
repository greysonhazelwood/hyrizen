# Hyrizen Linux
A beginner-friendly desktop on Debian 13 (Trixie) with Hyprland from trixie-backports.

**Status: never built or booted. Expect to fix something on the first build.**

## Build without a Linux PC (GitHub)
1. Create a GitHub repository and add everything in this folder, including the hidden `.github` folder.
2. Open Actions → Build Hyrizen ISO → Run workflow.
3. Download the `hyrizen-iso` artifact. If it fails, `build.log` inside it says why.

## Build on Debian 13
    sudo apt install live-build
    sudo bash build.sh

## Try it
Boot the ISO in a virtual machine with 3D acceleration turned on (Hyprland needs it).
If asked to log in: user `user`, password `live`. Disable Secure Boot on real PCs.

## Test before real use
- [ ] ISO boots (UEFI and BIOS) and reaches the desktop
- [ ] Bar, Apps, Settings, Software and Power menu work
- [ ] Wi-Fi, sound, Bluetooth
- [ ] Installer completes on an EMPTY virtual disk, with internet, and the installed system boots and asks for your password

## Still to do
Hyrizen branding (installer still says Debian), artwork, light theme, keyboard layout picker, accessibility.
