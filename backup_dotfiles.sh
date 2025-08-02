#!/bin/bash

# ============================
# Backup Dotfiles Hyprland & ~/.config
# ============================

# Direktori tujuan backup
BACKUP_DIR="$HOME/Documents/dotFiles"

# 1. Buat folder backup jika belum ada
mkdir -p "$BACKUP_DIR/.config"

# 2. Backup seluruh isi ~/.config
echo "[INFO] Membackup ~/.config ke $BACKUP_DIR/.config ..."
rsync -av --delete --exclude='Cache' --exclude='cache' ~/.config/ "$BACKUP_DIR/.config/"

# 3. Backup daftar paket
echo "[INFO] Membuat daftar paket..."
pacman -Qqen > "$BACKUP_DIR/pkglist.txt"      # Paket dari repo resmi
pacman -Qqem > "$BACKUP_DIR/aurlist.txt"      # Paket AUR

# 4. Buat file .gitignore jika belum ada
GITIGNORE="$BACKUP_DIR/.gitignore"
if [ ! -f "$GITIGNORE" ]; then
cat <<EOF > "$GITIGNORE"
# Abaikan cache dan file sementara
.cache/
Cache/
*.log
*.lock
*.bak
*.swp

# File sensitif
*.key
*.secret
EOF
fi

# 5. Buat README.md jika belum ada
README="$BACKUP_DIR/README.md"
if [ ! -f "$README" ]; then
cat <<EOF > "$README"
# Dotfiles Backup

Backup konfigurasi Hyprland dan seluruh isi ~/.config di Arch Linux.

## Cara Restore

1. Salin folder .config ke home:
   \`\`\`bash
   cp -r .config/* ~/.config/
   \`\`\`

2. Restore paket:
   \`\`\`bash
   sudo pacman -S --needed - < pkglist.txt
   yay -S --needed - < aurlist.txt
   \`\`\`

> **Peringatan:** Backup konfigurasi lama sebelum menimpa ~/.config.
EOF
fi

echo "[INFO] Backup selesai! Lokasi: $BACKUP_DIR"
