#!/usr/bin/env bash
# Re-copy the latest design variants into the app bundle.
# The dev sources stay where you build them; this is the one command that
# pulls the freshest HTML into www/variants/ before a rebuild.
#
#   npm run sync          # just refresh the bundled HTML
#   npm run ios           # refresh + push into Xcode + open it
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p www/variants
cp ../bjj-black/index.html        www/variants/black.html
cp ../bjj-light/index.html        www/variants/daylight.html
cp ../bjj-stoic/index.html        www/variants/stoic.html
cp ../bjj-timespent/index.html    www/variants/timespent.html
cp ../bjj-training-hub/index.html www/variants/v1.html

echo "Synced 5 designs into www/variants/"
