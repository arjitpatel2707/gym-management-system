#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! ls source_bundle.part*.b64 >/dev/null 2>&1; then
  echo "Missing source_bundle.part*.b64 transport files." >&2
  exit 1
fi

cat source_bundle.part*.b64 > source_bundle.b64
if base64 --decode source_bundle.b64 > gym-management-system-app.tar.xz 2>/dev/null; then
  :
elif base64 -D source_bundle.b64 > gym-management-system-app.tar.xz 2>/dev/null; then
  :
else
  echo "Unable to decode the source archive. Check that all part files are present." >&2
  exit 1
fi

tar -xJf gym-management-system-app.tar.xz
rm -f source_bundle.b64
echo "Source extracted. Import database/gym_management.sql in phpMyAdmin and configure config/database.php."
