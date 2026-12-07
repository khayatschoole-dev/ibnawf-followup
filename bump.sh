#!/bin/sh
# run before each deploy: stamps a new version so open pages reload themselves
V=$(date +%Y%m%d%H%M)
sed -i.bak "s/const APP_VERSION = '[0-9]*'/const APP_VERSION = '$V'/" admin.html teacher.html && rm -f admin.html.bak teacher.html.bak
printf '{"v":"%s"}\n' "$V" > version.json
echo "$V"
