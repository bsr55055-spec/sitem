#!/usr/bin/env bash
# Blog yazılarını üretir: tools/posts/<slug>.post -> blog/<slug>/index.html, ayrıca blog/index.html
# Tek başına çalıştırmak yerine: bash tools/build.sh
#
# .post dosya biçimi:
#   SLUG=instagram-reklami-nasil-verilir
#   TITLE=...                (<title>)
#   DESC=...                 (meta description)
#   H1=...
#   LEAD=...                 (giriş paragrafı / liste özeti)
#   DATE=2026-12-28          (yayın tarihi)
#   UPDATED=2027-01-15       (isteğe bağlı, güncelleme tarihi)
#   SERVICE=/meta-ads/|Meta Ads Yönetimi   (yazının yönlendirdiği hizmet)
#   ---BODY---
#   (HTML gövde)
#   ---FAQ---                (isteğe bağlı) Soru|Cevap satırları, çift tırnak kullanmayın

set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lib.sh

AUTHOR="Onur Başer"
mkdir -p blog

# Yazıları tarihe göre (yeniden eskiye) sırala
mapfile -t POSTS < <(for p in tools/posts/*.post; do printf '%s\t%s\n' "$(grep -m1 '^DATE=' "$p" | cut -d= -f2-)" "$p"; done | sort -r | cut -f2)

field() { grep -m1 "^$2=" "$1" | cut -d= -f2- || true; }

for post in "${POSTS[@]}"; do
  SLUG=$(field "$post" SLUG); TITLE=$(field "$post" TITLE); DESC=$(field "$post" DESC)
  H1=$(field "$post" H1); LEAD=$(field "$post" LEAD); DATE=$(field "$post" DATE)
  UPDATED=$(field "$post" UPDATED); [ -z "$UPDATED" ] && UPDATED="$DATE"
  SERVICE=$(field "$post" SERVICE); SERVICE_URL=${SERVICE%%|*}; SERVICE_NAME=${SERVICE#*|}
  BODY=$(awk '/^---BODY---$/{f=1;next} /^---FAQ---$/{f=0} f' "$post")
  FAQ_LINES=$(awk '/^---FAQ---$/{f=1;next} f && NF' "$post")
  URL="$SITE/blog/$SLUG/"
  WORDS=$(printf '%s' "$BODY" | sed 's/<[^>]*>/ /g' | wc -w)
  READ=$(( (WORDS + 199) / 200 ))

  FAQ_HTML=""; FAQ_LD=""; first=1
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

  FAQ_SECTION=""; FAQ_GRAPH=""
  if [ -n "$FAQ_HTML" ]; then
    FAQ_SECTION="
          <h2 id=\"sss\">Sık sorulan sorular</h2>
          <div class=\"faq-list\">
${FAQ_HTML}          </div>"
    FAQ_GRAPH=",
          { \"@type\": \"FAQPage\", \"mainEntity\": [${FAQ_LD}
          ] }"
  fi

  RELATED=""; n=0
  for other in "${POSTS[@]}"; do
    [ "$other" = "$post" ] && continue
    [ $n -ge 3 ] && break
    os=$(field "$other" SLUG); ot=$(field "$other" H1)
    RELATED+="              <li><a href=\"/blog/${os}/\">${ot}</a></li>
"
    n=$((n + 1))
  done
  RELATED_SECTION=""
  [ -n "$RELATED" ] && RELATED_SECTION="
          <h2>İlginizi çekebilecek diğer yazılar</h2>
          <ul class=\"post-related\">
${RELATED}          </ul>"

  WA_TEXT=$(printf 'Merhaba Onur Baser Digital, blogdaki %s yazınızı okudum, bilgi almak istiyorum.' "$H1" | urlencode_tr)
  H1_E=$(printf '%s' "$H1" | json_escape); DESC_E=$(printf '%s' "$DESC" | json_escape)

  mkdir -p "blog/$SLUG"
  {
    head_common "$TITLE" "$DESC" "$URL" article
    cat <<EOF
    <meta property="article:published_time" content="${DATE}" />
    <meta property="article:modified_time" content="${UPDATED}" />

    <script type="application/ld+json">
      {
        "@context": "https://schema.org",
        "@graph": [
          {
            "@type": "BlogPosting",
            "headline": "${H1_E}",
            "description": "${DESC_E}",
            "datePublished": "${DATE}",
            "dateModified": "${UPDATED}",
            "inLanguage": "tr-TR",
            "mainEntityOfPage": "${URL}",
            "image": "${SITE}/og-image.png",
            "author": { "@type": "Person", "name": "${AUTHOR}", "url": "${SITE}/" },
            "publisher": {
              "@type": "Organization",
              "name": "Onur Baser Digital",
              "url": "${SITE}/",
              "logo": { "@type": "ImageObject", "url": "${SITE}/apple-touch-icon.png" }
            }
          },
          {
            "@type": "BreadcrumbList",
            "itemListElement": [
              { "@type": "ListItem", "position": 1, "name": "Ana Sayfa", "item": "${SITE}/" },
              { "@type": "ListItem", "position": 2, "name": "Blog", "item": "${SITE}/blog/" },
              { "@type": "ListItem", "position": 3, "name": "${H1_E}", "item": "${URL}" }
            ]
          }${FAQ_GRAPH}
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
            <li><a href="/blog/">Blog</a></li>
            <li>${H1}</li>
          </ol>
          <h1>${H1}</h1>
          <p class="lead">${LEAD}</p>
          <p class="post-meta">
            <span>${AUTHOR}</span>
            <time datetime="${DATE}">$(tr_date "$DATE")</time>
            <span>${READ} dk okuma</span>
          </p>
        </div>
      </section>

      <section class="section">
        <article class="container prose">
${BODY}
${FAQ_SECTION}

          <aside class="service-promo">
            <p class="eyebrow">Profesyonel destek</p>
            <p>Bu süreci sizin yerinize uçtan uca yönetmemizi ister misiniz?</p>
            <a href="${SERVICE_URL}" class="button secondary">${SERVICE_NAME} hizmetini inceleyin →</a>
          </aside>

$(cta_box "$WA_TEXT")
${RELATED_SECTION}
        </article>
      </section>
    </main>

EOF
    page_footer
  } > "blog/$SLUG/index.html"
  echo "yazi: blog/$SLUG/index.html (${WORDS} kelime, ${READ} dk)"
done

# ---------- Blog ana sayfası ----------
CARDS=""
for post in "${POSTS[@]}"; do
  s=$(field "$post" SLUG); h=$(field "$post" H1); l=$(field "$post" LEAD); d=$(field "$post" DATE)
  CARDS+="            <article class=\"post-card\">
              <time datetime=\"${d}\">$(tr_date "$d")</time>
              <h2><a href=\"/blog/${s}/\">${h}</a></h2>
              <p>${l}</p>
              <a class=\"card-link\" href=\"/blog/${s}/\">Yazıyı oku →</a>
            </article>
"
done

BLOG_TITLE="Blog | Dijital Pazarlama, Meta Ads, Google Ads ve SEO Rehberleri – Onur Baser Digital"
BLOG_DESC="Instagram reklamları, Meta Ads, Google Ads, SEO, sosyal medya yönetimi ve WhatsApp otomasyonu hakkında uygulanabilir rehberler ve ipuçları."
{
  head_common "$BLOG_TITLE" "$BLOG_DESC" "$SITE/blog/"
  cat <<EOF

    <script type="application/ld+json">
      {
        "@context": "https://schema.org",
        "@graph": [
          { "@type": "Blog", "name": "Onur Baser Digital Blog", "url": "${SITE}/blog/", "inLanguage": "tr-TR" },
          {
            "@type": "BreadcrumbList",
            "itemListElement": [
              { "@type": "ListItem", "position": 1, "name": "Ana Sayfa", "item": "${SITE}/" },
              { "@type": "ListItem", "position": 2, "name": "Blog", "item": "${SITE}/blog/" }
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
            <li>Blog</li>
          </ol>
          <p class="eyebrow">Blog</p>
          <h1>Dijital pazarlama rehberleri</h1>
          <p class="lead">Instagram ve Facebook reklamları, Google Ads, SEO, sosyal medya yönetimi ve otomasyon hakkında işletmenizi büyütecek uygulanabilir bilgiler.</p>
        </div>
      </section>

      <section class="section">
        <div class="container">
          <div class="post-list">
${CARDS}          </div>
        </div>
      </section>
    </main>

EOF
  page_footer
} > blog/index.html
echo "blog listesi: blog/index.html (${#POSTS[@]} yazi)"
