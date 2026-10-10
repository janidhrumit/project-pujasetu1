/**
 * Dedicated Download App Section
 * 
 * Required Headline: "Your Puja Journey Starts With PujaSetu"
 * Required Text: "Explore Puja services, find suitable Pandits and complete your booking through the PujaSetu mobile app."
 * Buttons: "Download for Android", "Get the App"
 */

import { APP_CONFIG } from '../data/config.js';

export function createDownloadAppSection() {
  return `
    <section class="section" id="download-app">
      <div class="container">
        <div class="download-card">
          <div class="download-grid">
            <!-- Left: Headline, explanatory text, and store badges -->
            <div>
              <span class="section-tag" style="background: rgba(244, 163, 0, 0.15); color: var(--color-gold-light);">
                Get The Official App
              </span>
              
              <h2 style="font-size: clamp(2.2rem, 4vw, 3.2rem); color: #FFF; margin: 1rem 0 1.25rem 0; line-height: 1.18;">
                Your Puja Journey Starts <span class="text-gold">With PujaSetu</span>
              </h2>

              <p style="font-size: 1.15rem; color: var(--color-text-secondary); line-height: 1.7; margin-bottom: 2rem;">
                Explore Puja services, find suitable Pandits and complete your booking through the PujaSetu mobile app.
              </p>

              <!-- Conversion Badges -->
              <div class="download-badges">
                <a href="${APP_CONFIG.downloads.androidPlayStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" id="downloadAndroidBtn">
                  <span class="store-icon">🤖</span>
                  <div class="store-text">
                    <small>Download for</small>
                    <strong>Android</strong>
                  </div>
                </a>

                <button class="store-badge-btn" data-modal="download-modal" id="getAppBtn">
                  <span class="store-icon">📲</span>
                  <div class="store-text">
                    <small>Official Release</small>
                    <strong>Get the App</strong>
                  </div>
                </button>

                <a href="${APP_CONFIG.downloads.iosAppStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" id="downloadIosBtn">
                  <span class="store-icon">🍏</span>
                  <div class="store-text">
                    <small>Download for</small>
                    <strong>iOS Device</strong>
                  </div>
                </a>
              </div>

              <!-- Reassurance Footnote -->
              <div style="margin-top: 1.75rem; font-size: 0.85rem; color: var(--color-text-muted); display: flex; align-items: center; gap: 0.5rem;">
                <span>🔒</span>
                <span>Free download • Daily Panchang included • Verified Purohit profiles</span>
              </div>
            </div>

            <!-- Right: QR Code for Direct Phone Install -->
            <div style="display: flex; justify-content: center;">
              <div class="qr-code-box">
                <div class="qr-placeholder">
                  <svg width="130" height="130" viewBox="0 0 140 140" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect width="140" height="140" fill="white"/>
                    <rect x="10" y="10" width="36" height="36" fill="#120905"/>
                    <rect x="16" y="16" width="24" height="24" fill="white"/>
                    <rect x="22" y="22" width="12" height="12" fill="#F4A300"/>

                    <rect x="94" y="10" width="36" height="36" fill="#120905"/>
                    <rect x="100" y="16" width="24" height="24" fill="white"/>
                    <rect x="106" y="22" width="12" height="12" fill="#F4A300"/>

                    <rect x="10" y="94" width="36" height="36" fill="#120905"/>
                    <rect x="16" y="100" width="24" height="24" fill="white"/>
                    <rect x="22" y="106" width="12" height="12" fill="#F4A300"/>

                    <circle cx="70" cy="70" r="18" fill="#F4A300" opacity="0.2"/>
                    <text x="70" y="76" font-size="18" text-anchor="middle" fill="#8B1A1A" font-weight="bold">ॐ</text>

                    <rect x="52" y="16" width="8" height="8" fill="#120905"/>
                    <rect x="66" y="16" width="8" height="8" fill="#120905"/>
                    <rect x="80" y="16" width="8" height="8" fill="#120905"/>
                    <rect x="16" y="52" width="8" height="8" fill="#120905"/>
                    <rect x="28" y="66" width="8" height="8" fill="#120905"/>
                    <rect x="100" y="52" width="8" height="8" fill="#120905"/>
                    <rect x="114" y="66" width="8" height="8" fill="#120905"/>
                    <rect x="52" y="100" width="8" height="8" fill="#120905"/>
                    <rect x="66" y="114" width="8" height="8" fill="#120905"/>
                    <rect x="94" y="100" width="8" height="8" fill="#120905"/>
                    <rect x="108" y="114" width="8" height="8" fill="#120905"/>
                  </svg>
                </div>
                <h5 style="color: var(--color-gold-light); font-size: 1rem; margin-bottom: 0.35rem;">Scan QR with Phone</h5>
                <p style="color: var(--color-text-secondary); font-size: 0.8rem; margin: 0;">
                  Instantly open the app download page on your Android or iPhone camera
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  `;
}
