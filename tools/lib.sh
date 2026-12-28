#!/usr/bin/env bash
# Hizmet sayfaları ve blog için ortak parçalar. build-*.sh dosyaları bunu "source" eder.

SITE="https://onurbaserdigital.com"
WA="https://wa.me/905362397505"

json_escape() { sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'; }

# head_common TITLE DESC URL OG_TYPE
head_common() {
  cat <<EOF
<!DOCTYPE html>
<html lang="tr">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>$1</title>
    <meta name="description" content="$2" />
    <meta name="robots" content="index, follow" />
    <meta name="theme-color" content="#0b1020" />
    <link rel="canonical" href="$3" />
    <link rel="icon" href="/favicon.svg" type="image/svg+xml" />
    <link rel="apple-touch-icon" href="/apple-touch-icon.png" />

    <meta property="og:type" content="${4:-website}" />
    <meta property="og:locale" content="tr_TR" />
    <meta property="og:site_name" content="Onur Baser Digital" />
    <meta property="og:title" content="$1" />
    <meta property="og:description" content="$2" />
    <meta property="og:url" content="$3" />
    <meta property="og:image" content="${SITE}/og-image.png" />
    <meta name="twitter:card" content="summary_large_image" />
EOF
}

# head_end: tracking, fonts, css, </head>, header
head_end() {
  cat <<EOF

    <script src="/tracking.js"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="/styles.css" />
  </head>
  <body>
    <header class="site-header">
      <div class="container nav-wrap">
        <a href="/" class="brand" aria-label="Onur Baser Digital ana sayfa">
          <span class="brand-mark">OBD</span>
          <span class="brand-text">Onur Baser Digital</span>
        </a>

        <button class="nav-toggle" aria-label="Menü" aria-expanded="false">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <nav class="site-nav" id="siteNav">
          <a href="/meta-ads/">Meta Ads</a>
          <a href="/google-ads/">Google Ads</a>
          <a href="/sosyal-medya-yonetimi/">Sosyal Medya</a>
          <a href="/otomasyon/">Otomasyon</a>
          <a href="/seo/">SEO</a>
          <a href="/blog/">Blog</a>
          <a href="${WA}" target="_blank" rel="noreferrer" class="nav-cta">İletişime Geç</a>
        </nav>
      </div>
    </header>
EOF
}

page_footer() {
  cat <<EOF
    <footer class="site-footer">
      <div class="container footer-wrap">
        <a href="/" class="brand footer-brand">
          <span class="brand-mark">OBD</span>
          <span class="brand-text">Onur Baser Digital</span>
        </a>
        <nav class="footer-services" aria-label="Hizmetler">
          <a href="/meta-ads/">Meta Ads</a>
          <a href="/google-ads/">Google Ads</a>
          <a href="/sosyal-medya-yonetimi/">Sosyal Medya Yönetimi</a>
          <a href="/otomasyon/">Otomasyon</a>
          <a href="/seo/">SEO</a>
          <a href="/blog/">Blog</a>
        </nav>
        <div class="social-links">
          <a href="https://www.instagram.com/onurbaserdijital" target="_blank" rel="noreferrer">Instagram</a>
          <a href="https://facebook.com/onurbaserdigital" target="_blank" rel="noreferrer">Facebook</a>
          <a href="${WA}" target="_blank" rel="noreferrer">WhatsApp</a>
        </div>
      </div>
    </footer>

    <script src="/script.js"></script>
  </body>
</html>
EOF
}

# cta_box WA_TEXT_ENCODED
cta_box() {
  cat <<EOF
          <div class="cta-box">
            <h2>İşletmeniz için konuşalım</h2>
            <p>Hedeflerinizi ve bütçenizi dinleyip size özel bir yol haritası çıkaralım. İlk görüşme ücretsizdir.</p>
            <div class="hero-actions">
              <a href="${WA}?text=$1" class="button primary" target="_blank" rel="noreferrer">WhatsApp ile Yazın</a>
              <a href="/#iletisim" class="button secondary">Teklif Formu</a>
            </div>
          </div>
EOF
}

urlencode_tr() { sed -e 's/%/%25/g' -e 's/ /%20/g' -e 's/,/%2C/g' -e 's/?/%3F/g' -e 's/&/%26/g'; }

# Türkçe tarih: 2026-12-28 -> 28 Aralık 2026
tr_date() {
  local y m d
  IFS=- read -r y m d <<< "$1"
  local months=(Ocak Şubat Mart Nisan Mayıs Haziran Temmuz Ağustos Eylül Ekim Kasım Aralık)
  echo "$((10#$d)) ${months[$((10#$m - 1))]} $y"
}
