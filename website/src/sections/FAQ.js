/**
 * FAQ Section Component
 */

import { FAQ_ITEMS } from '../data/faqData.js';

export function createFAQSection() {
  const faqHtml = FAQ_ITEMS.map((item, index) => `
    <div class="faq-item ${index === 0 ? 'active' : ''}">
      <button class="faq-question" aria-expanded="${index === 0 ? 'true' : 'false'}" aria-controls="faq-ans-${index}">
        <span>${item.question}</span>
        <span class="faq-icon">+</span>
      </button>
      <div class="faq-answer" id="faq-ans-${index}">
        <p>${item.answer}</p>
      </div>
    </div>
  `).join('');

  return `
    <section class="section section-alt" id="faq">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Frequently Asked Questions</span>
          <h2 class="section-title">
            Got Questions? <span class="text-gold">We’re Here to Help</span>
          </h2>
          <div class="sacred-divider"><span>🪔</span></div>
          <p class="section-desc">
            Everything you need to know about exploring Puja services, downloading the app, connecting with certified Pandits, and scheduling sacred rituals.
          </p>
        </div>

        <div class="faq-accordion" id="faqAccordion">
          ${faqHtml}
        </div>

        <div style="text-align: center; margin-top: 3.5rem;">
          <p style="color: var(--color-text-secondary); margin-bottom: 1rem; font-size: 0.95rem;">
            Have a specific ritual question not covered here?
          </p>
          <a href="#contact" class="btn btn-outline btn-sm">
            Reach Out to Our Devotee Desk →
          </a>
        </div>
      </div>
    </section>
  `;
}

export function initFAQEvents() {
  const faqItems = document.querySelectorAll('.faq-item');

  faqItems.forEach(item => {
    const questionBtn = item.querySelector('.faq-question');
    if (questionBtn) {
      questionBtn.addEventListener('click', () => {
        const isActive = item.classList.contains('active');

        // Close other items
        faqItems.forEach(otherItem => {
          if (otherItem !== item) {
            otherItem.classList.remove('active');
            const otherBtn = otherItem.querySelector('.faq-question');
            if (otherBtn) otherBtn.setAttribute('aria-expanded', 'false');
          }
        });

        // Toggle clicked
        if (isActive) {
          item.classList.remove('active');
          questionBtn.setAttribute('aria-expanded', 'false');
        } else {
          item.classList.add('active');
          questionBtn.setAttribute('aria-expanded', 'true');
        }
      });
    }
  });
}
