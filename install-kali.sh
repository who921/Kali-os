#!/bin/bash

clear
echo -e "\e[1;32m[*] Memulai proses pemasangan Kali Custom Termux...\e[0m"

# 1. Update dan Install proot-distro
echo -e "\e[1;36m[*] Memeriksa dependensi (proot-distro)...\e[0m"
pkg update -y && pkg upgrade -y
pkg install proot-distro -y

# 2. Membuat file plugin distro agar muncul di 'proot-distro list'
echo -e "\e[1;36m[*] Menambahkan Kali Custom ke daftar proot-distro...\e[0m"
cat << 'EOF' > $PREFIX/etc/proot-distro/kali-custom.sh
DISTRO_NAME="Kali Custom 32-bit"
DISTRO_COMMENT="Kali Linux Minimal RootFS untuk OS 32-bit (armhf) dengan Animasi"
TARBALL_URL['arm']="https://kali.download/nethunter-images/current/rootfs/kali-nethunter-rootfs-minimal-armhf.tar.xz"
TARBALL_SHA256['arm']=""
EOF

# 3. Membuat file animasi dan shortcut login
echo -e "\e[1;36m[*] Membuat sistem animasi booting ala hacker...\e[0m"
cat << 'EOF' > $PREFIX/bin/kalilogin
#!/bin/bash

# --- Animasi Booting ---
clear
echo -e "\e[32m[ OK ]\e[0m Initializing core system parameters..."
sleep 0.2
echo -e "\e[32m[ OK ]\e[0m Mounting virtual filesystems..."
sleep 0.2
echo -e "\e[32m[ OK ]\e[0m Decrypting local payload..."
sleep 0.3
echo -e "\e[32m[ OK ]\e[0m Loading user environment..."
sleep 0.2

echo -n -e "\e[36mEstablishing connection: [\e[0m"
for i in {1..30}; do
    echo -n -e "\e[32m#\e[0m"
    sleep 0.05
done
echo -e "\e[36m] 100%\e[0m"
sleep 0.4

clear
echo -e "\e[1;31m========================================\e[0m"
echo -e "\e[1;31m          K A L I   S Y S T E M         \e[0m"
echo -e "\e[1;31m========================================\e[0m"
echo -e "\e[1;32mAccess Granted. Welcome, Root.\e[0m"
echo ""

# --- Perintah Masuk Distro dengan akses penyimpanan ---
proot-distro login kali-custom --bind /sdcard:/sdcard
EOF

# 4. Memberikan izin eksekusi
chmod +x $PREFIX/bin/kalilogin

echo -e "\e[1;32m[+] Pemasangan skrip selesai!\e[0m"
echo -e "\e[1;33m====================================================\e[0m"
echo -e "Silakan ketik perintah berikut:"
echo -e "1. \e[1;32mproot-distro list\e[0m (Untuk melihat distro di daftar)"
echo -e "2. \e[1;32mproot-distro install kali-custom\e[0m (Untuk mengunduh OS)"
echo -e "3. \e[1;32mkalilogin\e[0m (Untuk masuk menggunakan animasi)"
echo -e "\e[1;33m====================================================\e[0m"
