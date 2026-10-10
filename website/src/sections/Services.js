/**
 * Puja Services Catalog Section
 * 
 * CRITICAL RULE:
 * Informational service categories only.
 * Clicking a service does NOT create a booking.
 * Displays clear message: "To find a Pandit for this service, download the PujaSetu app."
 */

import { PUJA_SERVICES } from '../data/servicesData.js';

export function createServicesSection() {
  const cardsHtml = PUJA_SERVICES.map(service => `
    <div class="card service-card" data-service-id="${service.id}">
      <div class="service-card-top">
        <div class="service-card-icon">${service.icon}</div>
        <span class="service-card-badge">${service.category}</span>
      </div>

      <h3 class="service-card-title">${service.title}</h3>
      <div class="service-card-sanskrit">${service.sanskritName}</div>
      <p class="service-card-desc">${service.shortDesc}</p>

      <div class="service-card-footer">
        <span class="service-card-duration">
          ⏱️ ${service.duration}
        </span>
        <button class="service-card-cta view-service-btn" data-service-id="${service.id}" aria-label="Learn about ${service.title}">
          Ritual Details & Samagri →
        </button>
      </div>
    </div>
  `).join('');

  return `
    <section class="section" id="services">
      <div class="container">
        <!-- Section Header -->
        <div class="section-header">
          <span class="section-tag">Sacred Ceremonies</span>
          <h2 class="section-title">
            Explore Vedic <span class="text-gold">Puja Services</span>
          </h2>
          <div class="sacred-divider"><span>🪔</span></div>
          <p class="section-desc">
            Explore authentic Vedic rituals, discover their Shastric significance, and learn about recommended samagri. All Pandit bookings are completed exclusively inside the PujaSetu mobile app.
          </p>
        </div>

        <!-- Global Informational Notification Bar -->
        <div class="app-boundary-banner">
          <div class="app-boundary-content">
            <div class="app-boundary-icon">🕉️</div>
            <div class="app-boundary-text">
              <h4>Looking to book a Pandit for your ceremony?</h4>
              <p>
                Browse ritual details below. To schedule an experienced Purohit, pick your Muhurat, and confirm your booking, please download the PujaSetu mobile app.
              </p>
            </div>
          </div>
          <button class="btn btn-primary btn-sm" data-modal="download-modal">
            📱 Download App
          </button>
        </div>

        <!-- Services Grid -->
        <div class="services-grid" id="servicesGrid">
          ${cardsHtml}
        </div>

        <!-- Bottom Guidance Callout -->
        <div style="text-align: center; margin-top: 3.5rem; padding: 2rem; background: var(--color-bg-card); border-radius: var(--radius-lg); border: 1px dashed rgba(244, 163, 0, 0.3);">
          <h4 style="color: var(--color-gold-light); font-size: 1.2rem; margin-bottom: 0.5rem;">
            Need a Custom Ritual or Regional Sanskar?
          </h4>
          <p style="color: var(--color-text-secondary); max-width: 650px; margin: 0 auto 1.5rem auto; font-size: 0.95rem;">
            From Upanayana (Janeu) and Namkaran to Pitru Tarpan and Navchandi Yagna, our mobile app features 50+ specialized Vedic services with multi-lingual Pandits.
          </p>
          <button class="btn btn-secondary" data-modal="download-modal">
            📱 Open App to Discover All Pandits
          </button>
        </div>
      </div>
    </section>
  `;
}
