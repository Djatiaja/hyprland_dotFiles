# Dotfiles Backup

Backup konfigurasi Hyprland dan seluruh isi ~/.config di Arch Linux.

## Cara Restore

1. Salin folder .config ke home:
   ```bash
   cp -r .config/* ~/.config/
   ```

2. Restore paket:
   ```bash
   sudo pacman -S --needed - < pkglist.txt
   yay -S --needed - < aurlist.txt
   ```

> **Peringatan:** Backup konfigurasi lama sebelum menimpa ~/.config.
