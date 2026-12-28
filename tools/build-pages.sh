#!/usr/bin/env bash
# Hizmet sayfalarını üretir: tools/pages/<slug>.page dosyalarından <slug>/index.html oluşturur.
# Kullanım (sitem klasöründe): bash tools/build-pages.sh
#
# .page dosya biçimi:
#   SLUG=meta-ads
#   NAME=Meta Ads Yönetimi              (menü / breadcrumb adı)
#   TITLE=...                           (<title>, 60 karakter civarı)
#   DESC=...                            (meta description, 150-160 karakter)
#   H1=...
#   LEAD=...
#   SERVICE=...                         (schema.org Service adı)
#   ---BODY---
#   (HTML gövde)
#   ---FAQ---
#   Soru|Cevap                          (her satır bir soru; çift tırnak kullanmayın)

set -euo pipefail
cd "$(dirname "$0")/.."

SITE="https://onurbaserdigital.com"
WA="https://wa.me/905362397505"

json_escape() { sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'; }

nav_links() {
  cat <<EOF
          <a href="/meta-ads/">Meta Ads</a>
          <a href="/google-ads/">Google Ads</a>
          <a href="/sosyal-medya-yonetimi/">Sosyal Medya</a>
          <a href="/otomasyon/">Otomasyon</a>
          <a href="/seo/">SEO</a>
          <a href="/#iletisim">İletişim</a>
EOF
}

for page in tools/pages/*.page; do
  get() { grep -m1 "^$1=" "$page" | cut -d= -f2-; }
  SLUG=$(get SLUG); NAME=$(get NAME); TITLE=$(get TITLE); DESC=$(get DESC)
  H1=$(get H1); LEAD=$(get LEAD); SERVICE=$(get SERVICE)
  BODY=$(awk '/^---BODY---$/{f=1;next} /^---FAQ---$/{f=0} f' "$page")
  FAQ_LINES=$(awk '/^---FAQ---$/{f=1;next} f && NF' "$page")
  URL="$SITE/$SLUG/"

  FAQ_HTML=""
  FAQ_LD=""
  first=1
  while IFS='|' read -r q a; do
    [ -z "$q" ] && continue
    open=""; [ $first -eq 1 ] && open=" open"
    FAQ_HTML+="            <details${open}>
              <summary>${q}</summary>
              <p>${a}</p>
            </details>
"
    qe=$(printf '%s' "$q" | json_escape); ae=$(printf '%s' "$a" | json_escape)
    [ $first -eq 0 ] && FAQ_LD+=","
    FAQ_LD+="
          { \"@type\": \"Question\", \"name\": \"${qe}\", \"acceptedAnswer\": { \"@type\": \"Answer\", \"text\": \"${ae}\" } }"
    first=0
  done <<< "$FAQ_LINES"

  RELATED=""
  for other in tools/pages/*.page; do
    [ "$other" = "$page" ] && continue
    os=$(grep -m1 '^SLUG=' "$other" | cut -d= -f2-); on=$(grep -m1 '^NAME=' "$other" | cut -d= -f2-)
    RELATED+="              <li><a href=\"/${os}/\">${on}</a></li>
"
  done

  WA_TEXT=$(printf 'Merhaba Onur Baser Digital, %s hizmetiniz hakkında bilgi almak istiyorum.' "$NAME" | sed -e 's/ /%20/g' -e 's/,/%2C/g')
  NAME_E=$(printf '%s' "$NAME" | json_escape); SERVICE_E=$(printf '%s' "$SERVICE" | json_escape); DESC_E=$(printf '%s' "$DESC" | json_escape)

  mkdir -p "$SLUG"
  cat > "$SLUG/index.html" <<EOF
<!DOCTYPE html>
<html lang="tr">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>${TITLE}</title>
    <meta name="description" content="${DESC}" />
    <meta name="robots" content="index, follow" />
    <meta name="theme-color" content="#0b1020" />
    <link rel="canonical" href="${URL}" />
    <link rel="icon" href="/favicon.svg" type="image/svg+xml" />
    <link rel="apple-touch-icon" href="/apple-touch-icon.png" />

    <meta property="og:type" content="website" />
    <meta property="og:locale" content="tr_TR" />
    <meta property="og:site_name" content="Onur Baser Digital" />
    <meta property="og:title" content="${TITLE}" />
    <meta property="og:description" content="${DESC}" />
    <meta property="og:url" content="${URL}" />
    <meta property="og:image" content="${SITE}/og-image.png" />
    <meta name="twitter:card" content="summary_large_image" />

    <script type="application/ld+json">
      {
        "@context": "https://schema.org",
        "@graph": [
          {
            "@type": "Service",
            "name": "${SERVICE_E}",
            "serviceType": "${NAME_E}",
            "description": "${DESC_E}",
            "url": "${URL}",
            "areaServed": { "@type": "Country", "name": "Türkiye" },
            "provider": {
              "@type": "ProfessionalService",
              "name": "Onur Baser Digital",
              "url": "${SITE}/",
              "telephone": "+905362397505",
              "email": "info@onurbaserdigital.com"
            }
          },
          {
            "@type": "BreadcrumbList",
            "itemListElement": [
              { "@type": "ListItem", "position": 1, "name": "Ana Sayfa", "item": "${SITE}/" },
              { "@type": "ListItem", "position": 2, "name": "${NAME_E}", "item": "${URL}" }
            ]
          },
          {
            "@type": "FAQPage",
            "mainEntity": [${FAQ_LD}
            ]
          }
        ]
      }
    </script>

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
$(nav_links)
          <a href="${WA}" target="_blank" rel="noreferrer" class="nav-cta">İletişime Geç</a>
        </nav>
      </div>
    </header>

    <main>
      <section class="page-hero">
        <div class="container">
          <ol class="breadcrumb">
            <li><a href="/">Ana Sayfa</a></li>
            <li>${NAME}</li>
          </ol>
          <p class="eyebrow">${NAME}</p>
          <h1>${H1}</h1>
          <p class="lead">${LEAD}</p>
          <div class="hero-actions">
            <a href="${WA}?text=${WA_TEXT}" class="button primary" target="_blank" rel="noreferrer">Ücretsiz Ön Görüşme</a>
            <a href="#sss" class="button secondary">Sık Sorulan Sorular</a>
          </div>
        </div>
      </section>

      <section class="section">
        <div class="container prose">
${BODY}

          <h2 id="sss">Sık sorulan sorular</h2>
          <div class="faq-list">
${FAQ_HTML}          </div>

          <div class="cta-box">
            <h2>İşletmeniz için konuşalım</h2>
            <p>Hedeflerinizi ve bütçenizi dinleyip size özel bir yol haritası çıkaralım. İlk görüşme ücretsizdir.</p>
            <div class="hero-actions">
              <a href="${WA}?text=${WA_TEXT}" class="button primary" target="_blank" rel="noreferrer">WhatsApp ile Yazın</a>
              <a href="/#iletisim" class="button secondary">Teklif Formu</a>
            </div>
          </div>

          <h2>Diğer hizmetlerimiz</h2>
          <ul class="related-links">
${RELATED}          </ul>
        </div>
      </section>
    </main>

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
  echo "olusturuldu: $SLUG/index.html"
done
