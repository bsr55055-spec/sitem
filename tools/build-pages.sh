#!/usr/bin/env bash
# Hizmet sayfalarını üretir: tools/pages/<slug>.page dosyalarından <slug>/index.html oluşturur.
# Tek başına çalıştırmak yerine: bash tools/build.sh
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
source tools/lib.sh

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

  WA_TEXT=$(printf 'Merhaba Onur Baser Digital, %s hizmetiniz hakkında bilgi almak istiyorum.' "$NAME" | urlencode_tr)
  NAME_E=$(printf '%s' "$NAME" | json_escape); SERVICE_E=$(printf '%s' "$SERVICE" | json_escape); DESC_E=$(printf '%s' "$DESC" | json_escape)

  mkdir -p "$SLUG"
  {
    head_common "$TITLE" "$DESC" "$URL"
    cat <<EOF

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
EOF
    head_end
    cat <<EOF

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

$(cta_box "$WA_TEXT")

          <h2>Diğer hizmetlerimiz</h2>
          <ul class="related-links">
${RELATED}          </ul>
        </div>
      </section>
    </main>

EOF
    page_footer
  } > "$SLUG/index.html"
  echo "sayfa: $SLUG/index.html"
done
