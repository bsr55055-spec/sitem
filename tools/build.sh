#!/usr/bin/env bash
# Tüm üretilen sayfaları ve site haritasını oluşturur, sonra site-yukle klasörünü günceller.
# Kullanım (sitem klasöründe): bash tools/build.sh
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lib.sh

bash tools/build-pages.sh
bash tools/build-blog.sh

# ---------- sitemap.xml ----------
mtime() { date -r "$1" +%Y-%m-%d; }
entry() { printf '  <url>\n    <loc>%s</loc>\n    <lastmod>%s</lastmod>\n  </url>\n' "$1" "$2"; }

{
  echo '<?xml version="1.0" encoding="UTF-8"?>'
  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
  entry "$SITE/" "$(mtime index.html)"
  for page in tools/pages/*.page; do
    slug=$(grep -m1 '^SLUG=' "$page" | cut -d= -f2-)
    entry "$SITE/$slug/" "$(mtime "$page")"
  done
  newest=""
  for post in tools/posts/*.post; do
    slug=$(grep -m1 '^SLUG=' "$post" | cut -d= -f2-)
    d=$(grep -m1 '^UPDATED=' "$post" | cut -d= -f2- || true)
    [ -z "$d" ] && d=$(grep -m1 '^DATE=' "$post" | cut -d= -f2-)
    [[ "$d" > "$newest" ]] && newest="$d"
    entry "$SITE/blog/$slug/" "$d"
  done
  [ -n "$newest" ] && entry "$SITE/blog/" "$newest"
  echo '</urlset>'
} > sitemap.xml
echo "sitemap.xml: $(grep -c '<loc>' sitemap.xml) adres"

# ---------- site-yukle klasörü ----------
OUT="../../site-yukle"
if [ -d "$OUT" ]; then
  cp index.html styles.css script.js tracking.js robots.txt sitemap.xml og-image.png favicon.svg apple-touch-icon.png "$OUT/"
  for page in tools/pages/*.page; do
    slug=$(grep -m1 '^SLUG=' "$page" | cut -d= -f2-)
    mkdir -p "$OUT/$slug"; cp "$slug/index.html" "$OUT/$slug/"
  done
  rm -rf "$OUT/blog"; cp -r blog "$OUT/blog"
  echo "site-yukle guncellendi"
fi
