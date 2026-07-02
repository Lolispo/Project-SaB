#!/usr/bin/env bash
#
# Build the web (CheerpJ) version of Sticks and Boxes into webhost/.
#
# CheerpJ runs unmodified Java bytecode in the browser, but only Java 8 bytecode,
# so we compile with --release 8. The game loads image assets via new File("/app/"+name)
# (patched in PictureCreateClass) — CheerpJ mounts the web root at /app/, so the PNGs are
# shipped beside the JAR.
#
# Deploy (petterbuilds.com platform):
#   AWS_PROFILE=private ~/HobbyProjects/web-platform/scripts/deploy-app.sh sab webhost
set -euo pipefail
cd "$(dirname "$0")"

# Find a JDK (Homebrew keg is not on PATH by default).
JAVAC="$(command -v javac || echo /opt/homebrew/opt/openjdk/bin/javac)"
JAR="$(command -v jar || echo /opt/homebrew/opt/openjdk/bin/jar)"

SRC=SAB-Project
rm -rf "$SRC/out"; mkdir -p "$SRC/out"
"$JAVAC" --release 8 -d "$SRC/out" $(find "$SRC/src" -name '*.java')
"$JAR" --create --file webhost/SaB.jar --main-class main.Main -C "$SRC/out" .
cp "$SRC"/*.png webhost/
echo "✓ Built webhost/ ($(ls webhost | wc -l | tr -d ' ') files)"
