#!/usr/bin/env bash
# download-assets.sh
# Downloads images and PDFs from the live Drupal site into the Hugo static directory.
# Run once from the project root: bash scripts/download-assets.sh

set -e

IMAGES_DIR="static/images"
FILES_DIR="static/files"
BASE="https://westsidetherapy.com"

mkdir -p "$IMAGES_DIR" "$FILES_DIR"

echo "⬇  Downloading images..."

curl -sL "$BASE/themes/custom/westsidetherapy/images/logo.png" \
     -o "$IMAGES_DIR/logo.png" && echo "   ✓ logo.png"

curl -sL "$BASE/sites/default/files/inline-images/judy-bio-pic.jpg" \
     -o "$IMAGES_DIR/judy-bio-pic.jpg" && echo "   ✓ judy-bio-pic.jpg"

curl -sL "$BASE/sites/default/files/inline-images/judy_closeup.jpeg" \
     -o "$IMAGES_DIR/judy-closeup.jpeg" && echo "   ✓ judy-closeup.jpeg"

curl -sL "$BASE/sites/default/files/inline-images/iStock-636521992.jpg" \
     -o "$IMAGES_DIR/prayer-flags.jpg" && echo "   ✓ prayer-flags.jpg"

curl -sL "$BASE/sites/default/files/inline-images/office-location_0.png" \
     -o "$IMAGES_DIR/office-location.png" && echo "   ✓ office-location.png"

curl -sL "$BASE/sites/default/files/inline-images/Beech-Leaves-Falling-From-The-Tree-137932238_6720x3359.jpeg" \
     -o "$IMAGES_DIR/beech-leaves.jpg" && echo "   ✓ beech-leaves.jpg"

echo ""
echo "⬇  Downloading PDF forms..."

curl -sL "$BASE/sites/default/files/2019-02/Consent.pdf" \
     -o "$FILES_DIR/Consent.pdf" && echo "   ✓ Consent.pdf"

curl -sL "$BASE/sites/default/files/2019-02/Admission.pdf" \
     -o "$FILES_DIR/Admission.pdf" && echo "   ✓ Admission.pdf"

curl -sL "$BASE/sites/default/files/2019-02/ReleaseofInfo.pdf" \
     -o "$FILES_DIR/ReleaseofInfo.pdf" && echo "   ✓ ReleaseofInfo.pdf"

echo ""
echo "✅  All assets downloaded."
echo "    Run 'hugo server' to preview the site."
