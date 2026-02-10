
# ThinRDP OS (UEFI x86_64) - Minimal RDP Thinclient

## Features
- Install per ISO (USB)
- Installer fragt Netzwerk + RDP Ziel + User + Passwort
- Passwort wird verschlüsselt gespeichert (AES-CTR + HMAC), Schlüssel im TPM sealed
- Rootfs read-only, nur /data persistent RW
- Boot -> automatisch verbinden via FreeRDP, disconnect -> sofort reconnect

## Build-Host Voraussetzungen (Debian/Ubuntu)
sudo apt-get update
sudo apt-get install -y live-build squashfs-tools xorriso debootstrap \
  grub-efi-amd64-bin grub-pc-bin dosfstools parted rsync \
  dialog cryptsetup tpm2-tools openssl ca-certificates curl

## ISO bauen
cd iso
./build.sh
=> output: live-image-amd64.hybrid.iso

## ISO auf USB schreiben (Beispiel)
sudo dd if=live-image-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress oflag=sync

## Installation
- Von USB booten (UEFI)
- Installer startet automatisch
- Disk wählen, Daten eingeben
- Install -> Reboot -> USB abziehen

## Troubleshooting
- Wenn TPM nicht verfügbar, Installer bricht ab (by design).
- Netzwerk: wird beim Boot aus /data/thinrdp.conf gesetzt.
- Logs: journald volatile (RAM).
