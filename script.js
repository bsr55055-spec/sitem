const stats = [
  { value: '+150', label: 'Başarı Hikayesi' },
  { value: '+6 Yıl', label: 'Deneyim' },
  { value: '24/7', label: 'Otomasyon Desteği' }
];

const brands = ['Instagram', 'Facebook', 'Meta Ads', 'Google Ads', 'SEO', 'WhatsApp', 'Canva', 'Chatbot'];

const services = [
  {
    icon: '📱',
    title: 'Sosyal Medya Yönetimi',
    description:
      'Instagram ve Facebook için içerik planlaması, düzenli yayın yönetimi, yorum ve mesaj yöneticiliği, marka görünürlüğü artırma ve takipçi büyütme stratejileri.'
  },
  {
    icon: '📈',
    title: 'Dijital Pazarlama',
    description:
      'Hedef kitleye uygun reklam kampanyaları, etkinlik takibi, dönüşüm oranı optimizasyonu ve satış odaklı pazarlama süreçleri.'
  },
  {
    icon: '🤖',
    title: 'WhatsApp Bot & Otomasyon',
    description:
      'Özelleştirilmiş WhatsApp botları, otomatik cevap sistemleri, müşteri akışı, sipariş ve iletişim akışı yönetimi.'
  },
  {
    icon: '🎯',
    title: 'Meta Ads Yönetimi',
    description:
      'Görsel ve video reklam üretimi, hedefleme ve bütçe optimizasyonu ile daha az maliyetle daha yüksek dönüşüm sağlarım.'
  },
  {
    icon: '🧠',
    title: 'İçerik Stratejisi',
    description:
      'Marka kimliğine uygun içerik takvimi, grafik tasarım altyapısı, içerik üretim süreci ve sürdürülebilir paylaşım planı.'
  },
  {
    icon: '⚙️',
    title: 'Otomasyon Sistemleri',
    description:
      'İş süreçlerinizi kolaylaştıran otomasyon kurulumları, CRM entegreleri, veri toplama ve iş akışı optimizasyonu.'
  },
  {
    icon: '🔎',
    title: 'Google Ads Yönetimi',
    description:
      'Arama, görüntülü reklam ve YouTube kampanyaları; anahtar kelime araştırması, dönüşüm takibi ve bütçe optimizasyonu ile Google\'da sizi arayan müşteriye ulaşın.'
  },
  {
    icon: '🌐',
    title: 'SEO (Arama Motoru Optimizasyonu)',
    description:
      'Site içi ve teknik SEO, anahtar kelime stratejisi, içerik optimizasyonu ve Google Haritalar / İşletme Profili ile aramalarda üst sıralara çıkın.'
  }
];

const processSteps = [
  {
    number: '01',
    title: 'İhtiyaç Analizi',
    description:
      'Marka hedeflerinizi, hedef kitlenizi ve mevcut süreçlerinizi detaylı inceleyerek doğru stratejiyi belirliyoruz.'
  },
  {
    number: '02',
    title: 'Planlama',
    description:
      'İçerik, reklam, otomasyon ve bütçe planlamasını birlikte oluşturup büyüme roadmapi çıkarıyoruz.'
  },
  {
    number: '03',
    title: 'Uygulama',
    description:
      'Paylaşımlar, reklamlar, WhatsApp botları ve otomasyon sistemleri aktif şekilde hayata geçiriliyor.'
  },
  {
    number: '04',
    title: 'Optimizasyon',
    description:
      'Sonuçları analiz edip sürekli iyileştirme yaparak dönüşümü ve marka gücünü artırıyoruz.'
  }
];

const projects = [
  {
    tag: 'Instagram + Meta Ads',
    title: 'Gıda Markası Reklam Yönetimi',
    description: 'İçerik takvimi ve reklam optimizasyonu ile satışların %42 artışını sağladık.',
    visual: 'visual-one'
  },
  {
    tag: 'WhatsApp Otomasyonu',
    title: 'Salon & Hizmet Sektörü',
    description: 'Otomatik cevap, randevu akışı ve müşteri takibi ile dönüşümleri hızlandırdık.',
    visual: 'visual-two'
  },
  {
    tag: 'Sosyal Medya Yönetimi',
    title: 'E-ticaret Marka Büyütme',
    description: 'Kampanyaları ve içerik stratejisini düzenleyerek takipçi ve satış artışı sağladık.',
    visual: 'visual-three'
  },
  {
    tag: 'Google Ads + SEO',
    title: 'Yerel İşletme Google Görünürlüğü',
    description: 'Google Ads arama kampanyaları ve SEO çalışmasıyla aramalarda üst sıralara çıkarak web sitesi trafiğini ve müşteri taleplerini artırdık.',
    visual: 'visual-four'
  }
];

const results = [
  { value: '+320%', label: 'İçerik görünürlüğü' },
  { value: '+180%', label: 'Yönlendirme trafiği' },
  { value: '3x', label: 'Potansiyel müşteri' },
  { value: '24/7', label: 'Otomasyon desteği' }
];

const testimonials = [
  {
    quote:
      'Instagram hesabımızı yeniden canlandırdık. Yayın düzeni, reklamlar ve içerik stratejisi ile dönüşüm oranı ciddi şekilde yükseldi.',
    name: 'Ayşe K.',
    role: 'Gıda Markası Sahibi'
  },
  {
    quote:
      'WhatsApp botu ile müşteri iletişim sürecimizi otomatikleştirdik. Hem zaman kazandık hem de daha hızlı dönüşüm elde ettik.',
    name: 'Mehmet T.',
    role: 'Hizmet Sektörü'
  },
  {
    quote:
      'İçerik üretiminden reklam yönetimine kadar tüm süreçte profesyonel yaklaşımdan çok memnun kaldık.',
    name: 'Zeynep A.',
    role: 'E-Ticaret Operatörü'
  }
];

const faqs = [
  {
    question: 'Instagram ve Facebook için ayrı ayrı yönetim yapıyor musunuz?',
    answer:
      'Evet, her platform için ayrı içerik stratejisi, paylaşım düzeni ve hedefleme yaklaşımı sunuyorum.'
  },
  {
    question: 'WhatsApp botu nasıl çalışır?',
    answer:
      'Bot, müşteri sorularına otomatik cevap verir, yönlendirme yapar ve randevu veya sipariş takibi gibi süreçleri kolaylaştırır.'
  },
  {
    question: 'Başlangıç için gerekenler nelerdir?',
    answer:
      'Marka bilgileri, hedef kitleniz, iletişim kanalları ve varsa mevcut içerik materyalleriniz yeterli olacaktır.'
  }
];

const renderList = (selector, items, mapper) => {
  const container = document.querySelector(selector);
  if (!container) return;
  container.innerHTML = items.map(mapper).join('');
};

renderList(
  '#miniStats',
  stats,
  (item) => `
    <li>
      <strong>${item.value}</strong>
      <span>${item.label}</span>
    </li>
  `
);

renderList(
  '#brands',
  brands,
  (brand) => `<span>${brand}</span>`
);

renderList(
  '#servicesGrid',
  services,
  (service) => `
    <article class="service-card">
      <div class="icon-box">${service.icon}</div>
      <h3>${service.title}</h3>
      <p>${service.description}</p>
    </article>
  `
);

renderList(
  '#processGrid',
  processSteps,
  (step) => `
    <div class="process-step">
      <span class="step-number">${step.number}</span>
      <h3>${step.title}</h3>
      <p>${step.description}</p>
    </div>
  `
);

renderList(
  '#projectsGrid',
  projects,
  (project) => `
    <article class="project-card">
      <div class="project-visual ${project.visual}"></div>
      <div class="project-content">
        <span class="project-tag">${project.tag}</span>
        <h3>${project.title}</h3>
        <p>${project.description}</p>
      </div>
    </article>
  `
);

renderList(
  '#resultsGrid',
  results,
  (item) => `
    <div class="result-item">
      <strong>${item.value}</strong>
      <span>${item.label}</span>
    </div>
  `
);

renderList(
  '#testimonialsGrid',
  testimonials,
  (item) => `
    <blockquote class="testimonial-card">
      “${item.quote}”
      <footer>
        <strong>${item.name}</strong>
        <span>${item.role}</span>
      </footer>
    </blockquote>
  `
);

renderList(
  '#faqList',
  faqs,
  (faq, index) => `
    <details ${index === 0 ? 'open' : ''}>
      <summary>${faq.question}</summary>
      <p>${faq.answer}</p>
    </details>
  `
);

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
