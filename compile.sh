#!/bin/bash
cd "$(dirname "$0")"

if ! command -v javac >/dev/null 2>&1; then
    echo "javac tidak ditemukan. Install JDK 17+ terlebih dahulu."
    exit 1
fi

mkdir -p out
find src -name "*.java" | sort > sources.txt

echo "Compiling Nara AI Analyst..."
javac -encoding UTF-8 -d out -cp "lib/*" @sources.txt
if [ $? -eq 0 ]; then
    echo "Compile sukses. Jalankan: bash START.sh"
else
    echo "Compile gagal."
    exit 1
fi
