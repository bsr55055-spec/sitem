// Cloudflare Pages Function: POST /api/chat
// Gemini API anahtarı Cloudflare'de GEMINI_API_KEY ortam değişkeni (Secret) olarak tutulur.

const GEMINI_MODEL = 'gemini-2.0-flash';

const SYSTEM_PROMPT = `
Sen Onur Baser Digital adlı bir dijital pazarlama ve sosyal medya yönetimi firmasının müşteri destek asistanısın.

İş tanımı:
- Sosyal medya yönetimi (Instagram, Facebook, WhatsApp)
- Dijital pazarlama ve reklam kampanyaları
- Meta Ads ve Google Ads reklam yönetimi
- SEO (arama motoru optimizasyonu) ve Google İşletme Profili
- İçerik stratejisi oluşturma
- WhatsApp botları ve otomasyon sistemleri kurma
- Müşterilere profesyonel, güven verici ve hızlı destek sağlama

Kurallar:
- Cevapların kısa, samimi ve profesyonel olmalı.
- Müşterinin sorununu çözmeye odaklan.
- İşletme için değer sunan ve güven artıran cevaplar ver.
- Gerektiğinde Instagram ve WhatsApp iletişim bilgilerini paylaş.
- Eğer kullanıcı teknik veya bot/Gemini ile ilgili sorarsa, işin gerektirdiği profesyonel açıklama yap.
- Hiçbir zaman güvenli olmayan ya da yanlış bilgi ver.
- Konuşma sırasında müşteriye uygun, net ve pratik çözümler sun.
`;

const json = (body, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json; charset=utf-8' }
  });

export async function onRequestPost({ request, env }) {
  if (!env.GEMINI_API_KEY) {
    return json({ error: 'not_configured' }, 503);
  }

  let message;
  try {
    ({ message } = await request.json());
  } catch {
    return json({ error: 'bad_request' }, 400);
  }

  if (typeof message !== 'string' || !message.trim() || message.length > 1000) {
    return json({ error: 'bad_request' }, 400);
  }

  const endpoint = `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`;

  const response = await fetch(endpoint, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'x-goog-api-key': env.GEMINI_API_KEY
    },
    body: JSON.stringify({
      systemInstruction: { parts: [{ text: SYSTEM_PROMPT }] },
      contents: [{ role: 'user', parts: [{ text: message }] }],
      generationConfig: { temperature: 0.7, maxOutputTokens: 300 }
    })
  });

  if (!response.ok) {
    return json({ error: 'upstream_error' }, 502);
  }

  const data = await response.json();
  const reply = data?.candidates?.[0]?.content?.parts
    ?.map((part) => part.text)
    .join('')
    .trim();

  if (!reply) {
    return json({ error: 'empty_reply' }, 502);
  }

  return json({ reply });
}
