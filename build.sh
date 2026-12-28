#!/bin/sh
# Copy the website to dist and write the DayVer version in the footer.
set -eu
version=$(sh dayver.sh)

rm -rf dist
cp -R public dist
sed "s/{{version}}/$version/" public/index.html > dist/index.html
echo "Built version $version"
