/**
 * Download App Modal Component
 */

import { APP_CONFIG } from '../data/config.js';

export function createDownloadModal() {
  return `
    <div class="modal-overlay" id="downloadModalOverlay" role="dialog" aria-modal="true" aria-hidden="true">
      <div class="modal-container" id="downloadModalContainer" style="max-width: 580px;">
        <div class="modal-header">
          <div style="display: flex; align-items: center; gap: 0.85rem;">
            <div style="font-size: 2rem;">📱</div>
            <div>
              <h3 style="font-size: 1.35rem; color: var(--color-gold-light);">Get PujaSetu Mobile App</h3>
              <p style="font-size: 0.825rem; color: var(--color-text-muted); margin: 0;">Available on Android and iOS</p>
            </div>
          </div>
          <button class="modal-close" id="closeDownloadModalBtn" aria-label="Close dialog">&times;</button>
        </div>

        <div class="modal-body" style="text-align: center;">
          <div style="background: rgba(224, 178, 26, 0.08); border: 1px solid rgba(224, 178, 26, 0.25); border-radius: var(--radius-md); padding: 1rem 1.25rem; margin-bottom: 2rem; text-align: left;">
            <h5 style="color: var(--color-gold); font-size: 0.95rem; margin-bottom: 0.35rem;">
              ✨ Why Booking Happens in the App:
            </h5>
            <p style="font-size: 0.875rem; color: var(--color-text-secondary); margin: 0; line-height: 1.6;">
              The PujaSetu mobile app provides instant Pandit matching, real-time audio/chat consultations, verified Muhurat selection, and encrypted Dakshina handling.
            </p>
          </div>

          <!-- QR Code Preview Mockup -->
          <div style="display: inline-flex; flex-direction: column; align-items: center; background: #FFFDF8; border-radius: var(--radius-md); padding: 1.25rem; margin-bottom: 1.75rem; box-shadow: 0 4px 20px rgba(0,0,0,0.5);">
            <svg width="140" height="140" viewBox="0 0 140 140" fill="none" xmlns="http://www.w3.org/2000/svg">
              <!-- Stylized Sacred QR Code Pattern Mockup -->
              <rect width="140" height="140" fill="white"/>
              <!-- Corners -->
              <rect x="10" y="10" width="36" height="36" fill="#120905"/>
              <rect x="16" y="16" width="24" height="24" fill="white"/>
              <rect x="22" y="22" width="12" height="12" fill="#F4A300"/>

              <rect x="94" y="10" width="36" height="36" fill="#120905"/>
              <rect x="100" y="16" width="24" height="24" fill="white"/>
              <rect x="106" y="22" width="12" height="12" fill="#F4A300"/>

              <rect x="10" y="94" width="36" height="36" fill="#120905"/>
              <rect x="16" y="100" width="24" height="24" fill="white"/>
              <rect x="22" y="106" width="12" height="12" fill="#F4A300"/>

              <!-- Sacred Centre Om Motif in QR -->
              <circle cx="70" cy="70" r="18" fill="#F4A300" opacity="0.2"/>
              <text x="70" y="76" font-size="18" text-anchor="middle" fill="#8B1A1A" font-weight="bold">ॐ</text>

              <!-- QR Blocks -->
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
            <span style="color: #120905; font-size: 0.75rem; font-weight: 700; margin-top: 0.5rem; letter-spacing: 0.05em; text-transform: uppercase;">
              Scan to Get App on Mobile
            </span>
          </div>

          <!-- Download Action Buttons -->
          <div style="display: flex; flex-direction: column; gap: 1rem; max-width: 380px; margin: 0 auto;">
            <a href="${APP_CONFIG.downloads.androidPlayStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" style="justify-content: center;">
              <span class="store-icon">🤖</span>
              <div class="store-text">
                <small>Get It On (Placeholder)</small>
                <strong>Google Play Store</strong>
              </div>
            </a>

            <a href="${APP_CONFIG.downloads.iosAppStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" style="justify-content: center;">
              <span class="store-icon">🍏</span>
              <div class="store-text">
                <small>Download On (Placeholder)</small>
                <strong>Apple App Store</strong>
              </div>
            </a>

            <button class="btn btn-outline btn-sm" id="copyAppShareLinkBtn" style="margin-top: 0.5rem;">
              🔗 Copy App Download Link
            </button>
          </div>
        </div>

        <div class="modal-footer" style="justify-content: center;">
          <small style="color: var(--color-text-muted); font-size: 0.8rem;">
            *Download links will activate upon official app store publishing.
          </small>
        </div>
      </div>
    </div>
  `;
}

export function openDownloadModal() {
  const overlay = document.getElementById('downloadModalOverlay');
  if (overlay) {
    overlay.classList.add('active');
    overlay.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }
}

export function closeDownloadModal() {
  const overlay = document.getElementById('downloadModalOverlay');
  if (overlay) {
    overlay.classList.remove('active');
    overlay.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }
}
