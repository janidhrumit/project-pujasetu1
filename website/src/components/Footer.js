/**
 * Footer Component
 */

import { APP_CONFIG } from '../data/config.js';

export function createFooter() {
  const currentYear = new Date().getFullYear();

  return `
    <footer class="footer" id="footer">
      <div class="container">
        <div class="footer-top">
          <!-- Col 1: Brand & Bio -->
          <div class="footer-col">
            <a href="#home" class="brand-logo" style="margin-bottom: 1.25rem;">
              <img src="/assets/images/app_logo.png" alt="PujaSetu Logo" style="height: 42px;" onerror="this.style.display='none'" />
              <div class="brand-logo-text">
                <span class="brand-title">PujaSetu</span>
                <span class="brand-sub">पूजा सेतु</span>
              </div>
            </a>
            <p style="font-size: 0.925rem; line-height: 1.7; margin-bottom: 1.5rem;">
              ${APP_CONFIG.description}
            </p>
            <div style="font-size: 0.825rem; color: var(--color-gold); font-style: italic;">
              "यतो धर्मस्ततो जयः — Where there is Dharma, there is Victory."
            </div>
            
            <div class="social-links">
              <a href="${APP_CONFIG.social.facebook}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="Facebook">f</a>
              <a href="${APP_CONFIG.social.instagram}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="Instagram">📸</a>
              <a href="${APP_CONFIG.social.youtube}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="YouTube">▶</a>
              <a href="${APP_CONFIG.social.twitter}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="X (Twitter)">𝕏</a>
            </div>
          </div>

          <!-- Col 2: Quick Links -->
          <div class="footer-col">
            <h5>Navigation</h5>
            <ul class="footer-links">
              <li><a href="#home">Home</a></li>
              <li><a href="#about">About PujaSetu</a></li>
              <li><a href="#services">Puja Services</a></li>
              <li><a href="#how-it-works">How It Works</a></li>
              <li><a href="#for-pandits">For Pandits</a></li>
              <li><a href="#why-pujasetu">Why PujaSetu</a></li>
              <li><a href="#faq">Frequently Asked Questions</a></li>
              <li><a href="#contact">Contact & Support</a></li>
            </ul>
          </div>

          <!-- Col 3: Popular Rituals -->
          <div class="footer-col">
            <h5>Sacred Rituals</h5>
            <ul class="footer-links">
              <li><a href="#services">Ganesh Puja</a></li>
              <li><a href="#services">Satyanarayan Katha</a></li>
              <li><a href="#services">Griha Pravesh & Vastu</a></li>
              <li><a href="#services">Maha Rudrabhishek</a></li>
              <li><a href="#services">Navgraha Shanti</a></li>
              <li><a href="#services">Vedic Vivah Sanskar</a></li>
              <li><a href="#services">Havan & Yagna</a></li>
            </ul>
          </div>

          <!-- Col 4: Get The App -->
          <div class="footer-col">
            <h5>Download App</h5>
            <p style="font-size: 0.9rem; margin-bottom: 1.25rem;">
              Pandit discovery, real-time availability, and ritual bookings are completed securely in the mobile app.
            </p>
            <button class="btn btn-primary btn-sm" style="width: 100%; margin-bottom: 0.75rem;" data-modal="download-modal">
              📱 Download for Android
            </button>
            <button class="btn btn-secondary btn-sm" style="width: 100%;" data-modal="download-modal">
              🍏 Get iOS App
            </button>
            <div style="font-size: 0.75rem; color: var(--color-text-muted); margin-top: 0.75rem; text-align: center;">
              *No booking is processed on this website.
            </div>
          </div>
        </div>

        <div class="footer-bottom">
          <div>
            © ${currentYear} PujaSetu Technologies. All sacred rights reserved.
          </div>
          <div style="display: flex; gap: 1.5rem; flex-wrap: wrap;">
            <a href="#about" style="color: var(--color-text-muted);">Privacy Policy</a>
            <a href="#about" style="color: var(--color-text-muted);">Terms of Service</a>
            <a href="#faq" style="color: var(--color-text-muted);">Booking Disclaimer</a>
          </div>
        </div>
      </div>
    </footer>
  `;
}
