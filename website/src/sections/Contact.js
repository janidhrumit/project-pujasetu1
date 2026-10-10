/**
 * Contact Section Component
 * Provides clean contact placeholders and an inquiry form.
 */

import { APP_CONFIG } from '../data/config.js';
import { showToast } from '../components/Toast.js';

export function createContactSection() {
  return `
    <section class="section" id="contact">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Devotee & Pandit Support</span>
          <h2 class="section-title">
            Connect With <span class="text-gold">PujaSetu</span>
          </h2>
          <div class="sacred-divider"><span>🕉️</span></div>
          <p class="section-desc">
            Whether you have questions about ceremony vidhis, need app assistance, or wish to register as a Vedic Purohit, our seva team is at your service.
          </p>
        </div>

        <div class="contact-grid">
          <!-- Left: Contact Details & Hours -->
          <div>
            <h3 style="font-size: 1.6rem; color: #FFF; margin-bottom: 1rem;">
              We Welcome Your Questions & Feedback
            </h3>
            <p style="font-size: 1rem; color: var(--color-text-secondary); line-height: 1.7; margin-bottom: 2rem;">
              Reach out to our spiritual coordination team. For booking ceremonies or finding nearby Pandits, please use the <strong>PujaSetu Mobile App</strong>.
            </p>

            <div class="contact-info-list">
              <!-- Item 1: Coordination Desk -->
              <div class="contact-info-item">
                <div class="contact-info-icon">✉️</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Coordination Desk</div>
                  <a href="mailto:${APP_CONFIG.contact.coordinationEmail}" style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${APP_CONFIG.contact.coordinationEmail}
                  </a>
                </div>
              </div>

              <!-- Item 3: Phone Placeholder -->
              <div class="contact-info-item">
                <div class="contact-info-icon">📞</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Helpline (Placeholder)</div>
                  <a href="tel:${APP_CONFIG.contact.phone}" style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${APP_CONFIG.contact.phone}
                  </a>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); margin-top: 2px;">
                    ${APP_CONFIG.contact.workingHours}
                  </div>
                </div>
              </div>

              <!-- Item 4: Location -->
              <div class="contact-info-item">
                <div class="contact-info-icon">📍</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Sacred Headquarters</div>
                  <div style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${APP_CONFIG.contact.location}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Right: Interactive Inquiry Form -->
          <div>
            <form class="contact-form" id="contactForm" novalidate>
              <h4 style="font-size: 1.35rem; color: var(--color-gold-light); margin-bottom: 0.5rem;">
                Send an Inquiry
              </h4>
              <p style="font-size: 0.85rem; color: var(--color-text-muted); margin-bottom: 1.5rem;">
                Fill in your details below and our team will get back to you promptly.
              </p>

              <div class="form-group">
                <label class="form-label" for="contactName">Your Full Name *</label>
                <input type="text" id="contactName" class="form-control" placeholder="e.g. Ramesh Chandra Sharma" required />
              </div>

              <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                <div class="form-group">
                  <label class="form-label" for="contactEmail">Email Address *</label>
                  <input type="email" id="contactEmail" class="form-control" placeholder="ramesh@example.com" required />
                </div>
                <div class="form-group">
                  <label class="form-label" for="contactPhone">Phone Number</label>
                  <input type="tel" id="contactPhone" class="form-control" placeholder="+91 98765 43210" />
                </div>
              </div>

              <div class="form-group">
                <label class="form-label" for="contactTopic">Inquiry Category</label>
                <select id="contactTopic" class="form-control">
                  <option value="general">General Question about PujaSetu</option>
                  <option value="pandit-join">I want to join PujaSetu as a Pandit</option>
                  <option value="app-help">Help with the PujaSetu Mobile App</option>
                  <option value="feedback">Feedback & Suggestions</option>
                </select>
              </div>

              <div class="form-group">
                <label class="form-label" for="contactMessage">Your Message *</label>
                <textarea id="contactMessage" class="form-control" placeholder="Please write your inquiry here..." required></textarea>
              </div>

              <button type="submit" class="btn btn-primary" style="width: 100%;">
                ✉️ Send Message
              </button>
            </form>
          </div>
        </div>
      </div>
    </section>
  `;
}

export function initContactEvents() {
  const form = document.getElementById('contactForm');
  if (form) {
    form.addEventListener('submit', (e) => {
      e.preventDefault();
      const name = document.getElementById('contactName')?.value.trim();
      const email = document.getElementById('contactEmail')?.value.trim();
      const message = document.getElementById('contactMessage')?.value.trim();

      if (!name || !email || !message) {
        showToast('Please complete all required fields (*)', '⚠️');
        return;
      }

      // Simulate successful dispatch
      showToast('Thank you! Your message has been received. Our team will contact you shortly.', '🙏');
      form.reset();
    });
  }
}
