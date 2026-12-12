#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

echo ""
echo "============================================================"
echo "  CASNMap - Peta Interaktif Formasi CASN (CPNS & PPPK) 2026"
echo "============================================================"
echo ""

# 1. Cek apakah Node.js sudah terpasang
if ! command -v node >/dev/null 2>&1; then
  echo "[!] Node.js belum terpasang di komputer Anda."
  echo ""
  echo "Cara pasang (cukup 1 kali):"
  echo "  1. Download Node.js versi 22 atau terbaru di: https://nodejs.org"
  echo "  2. Install seperti aplikasi biasa sampai selesai."
  echo "  3. Jalankan ulang file MULAI-MAC-LINUX.command ini."
  echo ""
  if command -v open >/dev/null 2>&1; then
    open "https://nodejs.org/en/download" || true
  fi
  read -r -p "Tekan Enter untuk menutup..."
  exit 1
fi

# 2. Cek versi minimal Node.js >= 22
NODE_FULL="$(node -v)"
NODE_MAJOR="$(echo "$NODE_FULL" | sed 's/^v//' | cut -d. -f1)"
if [ "$NODE_MAJOR" -lt 22 ]; then
  echo "[!] Versi Node.js Anda ($NODE_FULL) masih terlalu lama."
  echo "    CASNMap membutuhkan Node.js versi 22 atau lebih baru."
  echo "    Silakan update di: https://nodejs.org/en/download"
  echo ""
  read -r -p "Tekan Enter untuk menutup..."
  exit 1
fi

# 3. Install dependensi otomatis saat pertama kali dijalankan
if [ ! -d "node_modules" ]; then
  echo "[1/3] Menyiapkan komponen aplikasi untuk pertama kali..."
  echo "      Mohon tunggu sekitar 1-2 menit (butuh koneksi internet)."
  echo ""
  npm install
  echo ""
else
  echo "[1/3] Komponen aplikasi sudah siap."
fi

# 4. Tarik data live resmi SSCASN BKN jika database belum ada
if [ ! -f "data/casnmap.db" ]; then
  echo "[2/3] Mengambil 30.000+ data formasi resmi SSCASN BKN 2026..."
  echo "      Mohon tunggu sekitar 15 detik."
  echo ""
  if ! npm run sync:sscasn; then
    echo ""
    echo "[!] Portal BKN sedang tidak dapat dijangkau. Menggunakan data contoh offline..."
    npm run db:seed
  fi
  echo ""
else
  echo "[2/3] Database formasi sudah tersedia."
fi

# 5. Buka browser otomatis begitu port 3000 siap
echo ""
echo "[3/3] Menjalankan CASNMap..."
echo ""
echo "  Browser akan terbuka otomatis ke: http://localhost:3000"
echo "  PENTING: Jangan tutup jendela terminal ini selama menggunakan CASNMap."
echo ""

(
  for _ in $(seq 1 45); do
    sleep 1
    if (echo >/dev/tcp/127.0.0.1/3000) >/dev/null 2>&1; then
      if command -v open >/dev/null 2>&1; then
        open "http://localhost:3000"
      elif command -v xdg-open >/dev/null 2>&1; then
        xdg-open "http://localhost:3000" >/dev/null 2>&1 &
      fi
      break
    fi
  done
) &

npm run dev
