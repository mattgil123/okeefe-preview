#!/usr/bin/env bash
# Publishes the preview for 48 hours from the first commit of index.html, then the "ended" page.
set -euo pipefail
START=$(git log --reverse --format=%ct -- index.html | sed -n 1p)
END=$((START + 48*3600)); NOW=${NOW:-$(date +%s)}
rm -rf _site; mkdir _site
printf 'User-agent: *\nDisallow:\n' > _site/robots.txt
if [ "$NOW" -ge "$END" ]; then cp expired.html _site/index.html; echo "expired=true"
else sed "s/__END__/$END/" index.html > _site/index.html; cp expired.html _site/; echo "expired=false"; fi
