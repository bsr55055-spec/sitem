const navToggle = document.querySelector('.nav-toggle');
const siteNav = document.querySelector('.site-nav');

if (navToggle && siteNav) {
  navToggle.addEventListener('click', () => {
    const isOpen = siteNav.classList.toggle('is-open');
    navToggle.setAttribute('aria-expanded', String(isOpen));
  });

  siteNav.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', () => {
      siteNav.classList.remove('is-open');
      navToggle.setAttribute('aria-expanded', 'false');
    });
  });
}

const contactForm = document.querySelector('#contactForm');

if (contactForm) {
  // Form mesajı, doldurulmuş hâliyle WhatsApp'a gönderilir.
  contactForm.addEventListener('submit', (event) => {
    event.preventDefault();
    const formData = new FormData(contactForm);
    const name = String(formData.get('name') || '').trim();
    const email = String(formData.get('email') || '').trim();
    const message = String(formData.get('message') || '').trim();

    const text =
      `Merhaba Onur Baser Digital, web sitenizden teklif almak istiyorum.\n\n` +
      `Ad: ${name}\nE-posta: ${email}\n\nMesaj: ${message}`;

    if (window.trackEvent) {
      window.trackEvent('Lead', { content_name: 'Teklif Formu' });
    }

    window.open(`https://wa.me/905362397505?text=${encodeURIComponent(text)}`, '_blank', 'noopener');

    const button = contactForm.querySelector('button');
    const originalText = button.textContent;
    button.textContent = 'WhatsApp açıldı, gönder\'e basın';
    button.disabled = true;

    setTimeout(() => {
      button.textContent = originalText;
      button.disabled = false;
      contactForm.reset();
    }, 4000);
  });
}

// WhatsApp ve Instagram bağlantılarına tıklamaları Pixel'e "Contact" olarak bildir.
document.addEventListener('click', (event) => {
  const link = event.target.closest('a[href]');
  if (!link || !window.trackEvent) return;

  if (link.href.includes('wa.me')) {
    window.trackEvent('Contact', { content_name: 'WhatsApp' });
  } else if (link.href.includes('instagram.com')) {
    window.trackEvent('Contact', { content_name: 'Instagram' });
  }
});

const chatbotToggle = document.querySelector('.chatbot-toggle');
const chatbotPanel = document.querySelector('.chatbot-panel');
const chatbotClose = document.querySelector('.chatbot-close');
const chatbotForm = document.querySelector('#chatbotForm');
const chatbotInput = document.querySelector('#chatbotInput');
const chatbotBody = document.querySelector('#chatbotBody');
const quickOptions = document.querySelectorAll('.quick-option');

const chatbotResponses = [
  {
    keywords: ['merhaba', 'selam', 'hello', 'hi'],
    response: 'Merhaba! Ben Onur Baser Digital asistanıyım. Sosyal medya yönetimi, dijital pazarlama, Meta Ads ve otomasyon hizmetleri hakkında size yardımcı olabilirim.'
  },
  {
    keywords: ['hizmet', 'yapıyorsunuz', 'ne yapıyorsunuz', 'sizin işiniz'],
    response: 'Biz Instagram, Facebook ve WhatsApp için sosyal medya yönetimi, dijital pazarlama, Meta Ads ve Google Ads yönetimi, SEO, içerik stratejisi ve otomasyon çözümleri sunuyoruz.'
  },
  {
    keywords: ['google', 'seo', 'arama motoru', 'reklam'],
    response: 'Google Ads ile arama, görüntülü reklam ve YouTube kampanyalarınızı yönetiyor; SEO çalışmasıyla web sitenizi ve Google İşletme Profilinizi aramalarda üst sıralara taşıyoruz. Detaylı bilgi için WhatsApp: 0536 239 75 05.'
  },
  {
    keywords: ['instagram', 'insta'],
    response: 'Instagram hesabımız için bu bağlantıyı kullanabilirsiniz: https://www.instagram.com/onurbaserdijital?utm_source=qr&stkn=ODZpbGJ2ZHFoaHQ5'
  },
  {
    keywords: ['whatsapp', 'numara', 'telefon', 'iletişim'],
    response: 'WhatsApp numaramız: 0536 239 75 05. İsterseniz doğrudan WhatsApp üzerinden iletişime geçebilirsiniz.'
  },
  {
    keywords: ['otomasyon', 'bot', 'chatbot', 'gemini'],
    response: 'Evet, otomasyon ve chatbot altyapısını kuruyoruz. Gemini ile daha akıllı ve iş tanımına uygun bir müşteri destek asistanı kurabiliriz.'
  },
  {
    keywords: ['fiyat', 'ücret', 'teklif'],
    response: 'İhtiyacınıza göre özel bir teklif hazırlıyoruz. İsterseniz iletişim formunu doldurup size özel çözüm planı sunabiliriz.'
  },
  {
    keywords: ['tesekkur', 'teşekkür', 'sağol'],
    response: 'Rica ederiz. Size her zaman yardımcı olmaktan mutluluk duyarız.'
  }
];

const createMessage = (text, type) => {
  const wrapper = document.createElement('div');
  wrapper.className = `chat-message ${type}`;

  const bubble = document.createElement('p');
  bubble.textContent = text;

  wrapper.appendChild(bubble);
  chatbotBody.appendChild(wrapper);
  chatbotBody.scrollTop = chatbotBody.scrollHeight;
};

const getLocalReply = (message) => {
  const lowerMessage = message.toLowerCase();

  const match = chatbotResponses.find((item) =>
    item.keywords.some((keyword) => lowerMessage.includes(keyword))
  );

  if (match) {
    return match.response;
  }

  return `İlgili konuyu net şekilde belirtemediniz. Ben Onur Baser Digital olarak sosyal medya yönetimi, dijital pazarlama, Meta Ads, WhatsApp botları ve otomasyon hizmetleri hakkında destek sağlayabilirim. İsterseniz servislerimizi anlatabilirim ya da WhatsApp üzerinden iletişime geçebilirsiniz.`;
};

const getGeminiReply = async (message) => {
  // Gemini çağrısı sunucu tarafında yapılır (functions/api/chat.js); anahtar tarayıcıya gitmez.
  const response = await fetch('/api/chat', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json'
    },
    body: JSON.stringify({ message })
  });

  if (!response.ok) {
    throw new Error(`Chat request failed with status ${response.status}`);
  }

  const data = await response.json();

  if (!data?.reply) {
    throw new Error('Chat response did not contain usable content.');
  }

  return data.reply;
};

const sendBotMessage = async (message, isUserMessage = false) => {
  if (!message.trim()) return;

  if (isUserMessage) {
    createMessage(message, 'user');
  }

  try {
    const reply = await getGeminiReply(message);
    createMessage(reply, 'bot');
  } catch (error) {
    const fallbackReply = getLocalReply(message);
    createMessage(fallbackReply, 'bot');
  }
};

if (chatbotToggle && chatbotPanel) {
  chatbotToggle.addEventListener('click', () => {
    const isOpen = chatbotPanel.classList.toggle('is-open');
    chatbotToggle.setAttribute('aria-expanded', String(isOpen));
  });
}

if (chatbotClose && chatbotPanel) {
  chatbotClose.addEventListener('click', () => {
    chatbotPanel.classList.remove('is-open');
    chatbotToggle.setAttribute('aria-expanded', 'false');
  });
}

if (chatbotForm) {
  chatbotForm.addEventListener('submit', (event) => {
    event.preventDefault();
    const message = chatbotInput.value.trim();
    if (!message) return;

    sendBotMessage(message, true);
    chatbotInput.value = '';
    chatbotInput.focus();
  });
}

quickOptions.forEach((button) => {
  button.addEventListener('click', () => {
    const message = button.dataset.message;
    if (!message) return;
    sendBotMessage(message, true);
    chatbotInput.focus();
  });
});
