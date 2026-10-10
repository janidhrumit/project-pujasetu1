/**
 * Why PujaSetu Section
 * 
 * Features:
 * - Trusted Pandit Profiles
 * - Easy Puja Discovery
 * - Convenient Mobile Booking
 * - Multiple Puja Services
 * - Simple User Experience
 * - Location-Based Discovery
 */

export function createWhyPujaSetuSection() {
  const features = [
    {
      icon: '🛡️',
      title: 'Trusted Pandit Profiles',
      desc: 'Transparent profiles highlighting educational lineage, Vedic Shakha, years in priestcraft, and authentic devotee community reviews.'
    },
    {
      icon: '🔍',
      title: 'Easy Puja Discovery',
      desc: 'Browse by festival, family milestone, or astrological need with detailed ritual guidelines and recommended samagri checklists.'
    },
    {
      icon: '📲',
      title: 'Convenient Mobile Booking',
      desc: 'Complete ceremony scheduling, date/time confirmation, and direct priest communication from your smartphone in minutes.'
    },
    {
      icon: '🕉️',
      title: 'Multiple Puja Services',
      desc: 'Over 50+ ceremonies ranging from daily Havan and Griha Pravesh to sacred Sanskars, Navgraha Shanti, and festive pujas.'
    },
    {
      icon: '✨',
      title: 'Simple User Experience',
      desc: 'Intuitive interface available in multiple regional languages, designed to make spiritual planning effortless for every generation.'
    },
    {
      icon: '📍',
      title: 'Location-Based Discovery',
      desc: 'Find qualified Pandits residing near your neighborhood for punctual arrival, regional customs alignment, and seamless home visits.'
    }
  ];

  const cardsHtml = features.map(feat => `
    <div class="card why-card">
      <div class="why-icon">${feat.icon}</div>
      <h4>${feat.title}</h4>
      <p>${feat.desc}</p>
    </div>
  `).join('');

  return `
    <section class="section section-alt" id="why-pujasetu">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Devotee Benefits</span>
          <h2 class="section-title">
            Why Choose <span class="text-gold">PujaSetu</span>
          </h2>
          <div class="sacred-divider"><span>🪔</span></div>
          <p class="section-desc">
            We combine reverent devotion with modern convenience to ensure your spiritual ceremonies are performed with utmost sanctity, clarity, and peace of mind.
          </p>
        </div>

        <div class="why-grid">
          ${cardsHtml}
        </div>
      </div>
    </section>
  `;
}
