#!/bin/sh
# Builds the zip for the version in install.xml and enters version, address and checksum in repo.xml.
# Usage: .github/build.sh [folder for the zip]
set -e
cd "$(dirname "$0")/.."

version=$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' install.xml)
zip="${1:-.}/LiquidGlass-$version.zip"
url="https://github.com/MadPatrick/lms_Liquidglass/releases/download/v$version/LiquidGlass-$version.zip"

git archive --format=zip -o "$zip" HEAD
sha=$(sha1sum "$zip" | cut -d' ' -f1)

sed -i -e "s|\(<plugin name=\"LiquidGlass\" version=\"\)[^\"]*|\1$version|" \
	-e "s|<url>.*</url>|<url>$url</url>|" \
	-e "s|<sha>.*</sha>|<sha>$sha</sha>|" repo.xml

echo "$zip"
