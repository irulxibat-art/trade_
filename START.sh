#!/usr/bin/env bash
# Nara AI Analyst — launcher portable Linux x64.
# Semua state Java diarahkan ke flashdisk; tidak memakai home/temp pengguna.
set -euo pipefail

APP_HOME="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$APP_HOME"

PORTABLE_ROOT="$APP_HOME/.portable"
mkdir -p "$PORTABLE_ROOT/home" "$PORTABLE_ROOT/tmp" "$PORTABLE_ROOT/prefs" \
         "$PORTABLE_ROOT/logs" data logs screenshots backup out config

if [ ! -f "config/nara.properties" ]; then
    if [ -f "config/nara.properties.example" ]; then
        cp "config/nara.properties.example" "config/nara.properties"
    else
        printf 'groq.api.key=\nmt5.server.port=8081\ndebug.enabled=false\n' > "config/nara.properties"
    fi
    echo "Isi groq.api.key di config/nara.properties sebelum memakai fitur AI."
fi

if [ ! -d "out/com" ]; then
    echo "Belum dikompilasi. Jalankan: bash compile.sh"
    exit 1
fi

JAVA_BIN="$APP_HOME/portable-runtime/linux/bin/java"
if [ ! -f "$JAVA_BIN" ]; then
    echo "Runtime Java portable Linux tidak ditemukan di portable-runtime/linux."
    echo "Paket belum lengkap; salin JRE 17 Linux x64 ke folder tersebut."
    exit 1
fi

if ! "$JAVA_BIN" -version >/dev/null 2>&1; then
    echo "Runtime portable tidak dapat dieksekusi dari flashdisk ini."
    echo "Kemungkinan drive dipasang dengan opsi noexec; pasang ulang dengan opsi exec lalu coba lagi."
    exit 1
fi

echo "Menjalankan Nara dari flashdisk (state aplikasi tersimpan di .portable/ dan folder proyek)."
exec "$JAVA_BIN" \
    -Duser.home="$PORTABLE_ROOT/home" \
    -Djava.io.tmpdir="$PORTABLE_ROOT/tmp" \
    -Djava.util.prefs.userRoot="$PORTABLE_ROOT/prefs" \
    -Djava.util.prefs.systemRoot="$PORTABLE_ROOT/prefs-system" \
    -cp "out:lib/*" \
    com.irul.trading.MainFrame
