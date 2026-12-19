#!/bin/zsh
set -eo pipefail
xcodegen generate
xcodebuild -project Locus.xcodeproj -scheme Locus -configuration Release \
  -destination 'generic/platform=iOS' -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" build 2>&1 | grep -E "error:|BUILD"
rm -rf Payload Locus-test.ipa
mkdir Payload
cp -R build/Build/Products/Release-iphoneos/Locus.app Payload/
zip -qr Locus-test.ipa Payload
echo "Fertig: Locus-test.ipa"
