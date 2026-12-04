#!/bin/bash
# Sets the version the Release workflow ships next. See RELEASE.md.
# Usage: ./update_version.sh 2.11.1
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <new_version>"
    echo "Example: $0 2.11.1"
    exit 1
fi

NEW_VERSION=$1
ID='(0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*)'
SEMVER="^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-$ID(\.$ID)*)?\$"
if [[ ! $NEW_VERSION =~ $SEMVER ]]; then
    echo "Error: version must be X.Y.Z or X.Y.Z-label (e.g. 2.11.1 or 2.12.0-beta.1)"
    exit 1
fi

cd "$(dirname "$0")"
echo "$NEW_VERSION" > VERSION
sed -i '' "s/^\(  s\.version = '\).*\('\)$/\1$NEW_VERSION\2/" gr4vy-ios.podspec
sed -i '' "s|\(\.package(url: \"https://github.com/gr4vy/gr4vy-ios\", from: \"\)[^\"]*\(\")\)|\1$NEW_VERSION\2|" README.md

echo "Version set to $NEW_VERSION in VERSION, gr4vy-ios.podspec and README.md."
echo "Next: merge it in a PR, then approve the Release run that starts once CI passes on main."
