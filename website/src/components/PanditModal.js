/**
 * Pandit Onboarding Informational Modal
 */

import { APP_CONFIG } from '../data/config.js';

export function createPanditModal() {
  return `
    <div class="modal-overlay" id="panditModalOverlay" role="dialog" aria-modal="true" aria-hidden="true">
      <div class="modal-container" id="panditModalContainer" style="max-width: 620px;">
        <div class="modal-header">
          <div style="display: flex; align-items: center; gap: 0.85rem;">
            <div style="font-size: 2rem;">🪔</div>
            <div>
              <h3 style="font-size: 1.35rem; color: var(--color-gold-light);">Join PujaSetu as a Vedic Pandit</h3>
              <p style="font-size: 0.825rem; color: var(--color-text-muted); margin: 0;">Empowering Vedic Priests with Digital Reach</p>
            </div>
          </div>
          <button class="modal-close" id="closePanditModalBtn" aria-label="Close dialog">&times;</button>
        </div>

        <div class="modal-body">
          <div style="background: rgba(139, 26, 26, 0.25); border: 1px solid rgba(244, 163, 0, 0.3); border-radius: var(--radius-md); padding: 1.25rem; margin-bottom: 1.75rem;">
            <h4 style="color: var(--color-gold-light); font-size: 1.05rem; margin-bottom: 0.35rem;">
              Dedicated Pandit Companion App
            </h4>
            <p style="font-size: 0.9rem; color: var(--color-text-secondary); margin: 0; line-height: 1.6;">
              PujaSetu offers a dedicated Priest Portal inside the mobile application. Manage your ritual calendar, accept or reschedule ceremonies, set Dakshina, and communicate with devotees.
            </p>
          </div>

          <h5 style="font-size: 0.95rem; color: var(--color-gold-light); margin-bottom: 0.75rem; text-transform: uppercase; letter-spacing: 0.05em;">
            Onboarding Requirements:
          </h5>

          <div style="display: flex; flex-direction: column; gap: 0.85rem; margin-bottom: 1.75rem;">
            <div style="display: flex; align-items: flex-start; gap: 0.75rem;">
              <span style="color: var(--color-gold); font-size: 1.1rem;">✓</span>
              <div>
                <strong style="color: var(--color-text-primary); font-size: 0.925rem;">Gurukul or Traditional Vedic Lineage:</strong>
                <p style="font-size: 0.85rem; color: var(--color-text-secondary); margin: 0;">Details of Veda Shakha, Jyotish credentials, or ritual mentorship.</p>
              </div>
            </div>

            <div style="display: flex; align-items: flex-start; gap: 0.75rem;">
              <span style="color: var(--color-gold); font-size: 1.1rem;">✓</span>
              <div>
                <strong style="color: var(--color-text-primary); font-size: 0.925rem;">Ritual Specializations:</strong>
                <p style="font-size: 0.85rem; color: var(--color-text-secondary); margin: 0;">Specify your expertise (Havan, Vivah Sanskar, Vastu, Rudrabhishek, Katha, etc.).</p>
              </div>
            </div>

            <div style="display: flex; align-items: flex-start; gap: 0.75rem;">
              <span style="color: var(--color-gold); font-size: 1.1rem;">✓</span>
              <div>
                <strong style="color: var(--color-text-primary); font-size: 0.925rem;">Linguistic Proficiency:</strong>
                <p style="font-size: 0.85rem; color: var(--color-text-secondary); margin: 0;">Languages you conduct ceremonies in (Sanskrit, Hindi, Gujarati, Marathi, Tamil, etc.).</p>
              </div>
            </div>

            <div style="display: flex; align-items: flex-start; gap: 0.75rem;">
              <span style="color: var(--color-gold); font-size: 1.1rem;">✓</span>
              <div>
                <strong style="color: var(--color-text-primary); font-size: 0.925rem;">Government Identity Verification:</strong>
                <p style="font-size: 0.85rem; color: var(--color-text-secondary); margin: 0;">Secure KYC to maintain sacred trust and safety across the devotee community.</p>
              </div>
            </div>
          </div>

          <div style="text-align: center; background: var(--color-bg-card); padding: 1.25rem; border-radius: var(--radius-md); border: 1px solid var(--color-border);">
            <p style="font-size: 0.875rem; color: var(--color-text-secondary); margin-bottom: 0.75rem;">
              Questions regarding Pandit enrollment? Contact our Priest Coordination Desk:
            </p>
            <a href="mailto:${APP_CONFIG.contact.inquiryEmail}" style="color: var(--color-saffron); font-weight: 700; font-size: 0.95rem;">
              ✉️ ${APP_CONFIG.contact.inquiryEmail}
            </a>
          </div>
        </div>

        <div class="modal-footer" style="justify-content: space-between;">
          <button class="btn btn-outline btn-sm" id="modalDismissPanditBtn">Close</button>
          <button class="btn btn-primary btn-sm" id="panditModalDownloadBtn" data-modal="download-modal">
            📱 Download App & Register as Pandit
          </button>
        </div>
      </div>
    </div>
  `;
}

export function openPanditModal() {
  const overlay = document.getElementById('panditModalOverlay');
  if (overlay) {
    overlay.classList.add('active');
    overlay.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }
}

export function closePanditModal() {
  const overlay = document.getElementById('panditModalOverlay');
  if (overlay) {
    overlay.classList.remove('active');
    overlay.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }
}
