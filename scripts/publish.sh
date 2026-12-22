#!/bin/bash
set -euo pipefail
# Publish only a signed, notarized Firefly DMG from scripts/build.sh.
source "$(dirname "$0")/_common.sh"
REPO="hopeugetherpes/Firefly"
VERSION=$(awk '/MARKETING_VERSION:/ {print $2; exit}' project.yml)
DMG="build/Firefly-Browser-${VERSION}.dmg"
[[ -f "$DMG" ]] || die "Build the DMG first."
codesign --verify --strict "$DMG"
xcrun stapler validate "$DMG"
git add project.yml
git diff --staged --quiet || git commit -m "chore(release): v$VERSION"
git push origin main
gh release create "v$VERSION" "$DMG" --repo "$REPO" --target main --title "Firefly $VERSION" --generate-notes
