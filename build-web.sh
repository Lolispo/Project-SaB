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

# Find a real JDK. Avoid the macOS /usr/bin/javac stub (which errors when no JDK is
# linked); prefer JAVA_HOME, then the Homebrew openjdk keg.
JAVAC=""
for c in "${JAVA_HOME:+$JAVA_HOME/bin/javac}" \
         /opt/homebrew/opt/openjdk/bin/javac \
         /usr/local/opt/openjdk/bin/javac; do
  if [ -n "$c" ] && [ -x "$c" ]; then JAVAC="$c"; break; fi
done
[ -n "$JAVAC" ] || { echo "No JDK found. Install one: brew install openjdk" >&2; exit 1; }
JAR="$(dirname "$JAVAC")/jar"

SRC=SAB-Project
rm -rf "$SRC/out"; mkdir -p "$SRC/out"
"$JAVAC" --release 8 -d "$SRC/out" $(find "$SRC/src" -name '*.java')
"$JAR" --create --file webhost/SaB.jar --main-class main.Main -C "$SRC/out" .
cp "$SRC"/*.png webhost/
echo "✓ Built webhost/ ($(ls webhost | wc -l | tr -d ' ') files)"
