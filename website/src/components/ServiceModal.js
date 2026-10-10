/**
 * Service Detail Informational Modal
 * 
 * CRITICAL REQUIREMENT:
 * Clicking any service must NOT create a booking or allow date/time selection.
 * It strictly displays ritual info and prompts the visitor:
 * "Want to book a Pandit? Download the PujaSetu app to search for Pandits and complete your booking."
 */

export function createServiceModal() {
  return `
    <div class="modal-overlay" id="serviceModalOverlay" role="dialog" aria-modal="true" aria-hidden="true">
      <div class="modal-container" id="serviceModalContainer">
        <div class="modal-header">
          <div style="display: flex; align-items: center; gap: 1rem;">
            <div id="modalServiceIcon" style="font-size: 2.2rem;">🕉️</div>
            <div>
              <h3 id="modalServiceTitle" style="font-size: 1.4rem; color: var(--color-gold-light);">Service Title</h3>
              <div id="modalServiceSanskrit" style="font-size: 0.85rem; color: var(--color-saffron);">संस्कृत नाम</div>
            </div>
          </div>
          <button class="modal-close" id="closeServiceModalBtn" aria-label="Close dialog">&times;</button>
        </div>

        <div class="modal-body">
          <!-- Mandatory Booking Restriction Alert Callout -->
          <div style="background: rgba(244, 163, 0, 0.12); border: 1px solid rgba(244, 163, 0, 0.35); border-radius: var(--radius-md); padding: 1.25rem; margin-bottom: 1.75rem; display: flex; align-items: center; gap: 1rem;">
            <span style="font-size: 1.75rem; flex-shrink: 0;">📱</span>
            <div>
              <strong style="color: var(--color-saffron-light); font-size: 0.95rem; display: block; margin-bottom: 0.2rem;">
                Want to book a Pandit for this ceremony?
              </strong>
              <p style="font-size: 0.875rem; color: var(--color-text-secondary); margin: 0;">
                Download the PujaSetu app to search for certified Pandits, check auspicious Muhurats, and complete your booking.
              </p>
            </div>
          </div>

          <div style="margin-bottom: 1.5rem;">
            <h5 style="font-size: 0.95rem; color: var(--color-gold-light); margin-bottom: 0.5rem; text-transform: uppercase; letter-spacing: 0.05em;">Ritual Significance</h5>
            <p id="modalServiceDesc" style="font-size: 0.95rem; line-height: 1.7; color: var(--color-text-secondary);"></p>
          </div>

          <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.25rem; margin-bottom: 1.75rem;">
            <div style="background: var(--color-bg-card); padding: 1rem; border-radius: var(--radius-md); border: 1px solid var(--color-border);">
              <span style="font-size: 0.75rem; color: var(--color-text-muted); text-transform: uppercase;">Estimated Duration</span>
              <div id="modalServiceDuration" style="font-size: 1.05rem; font-weight: 700; color: var(--color-text-primary); margin-top: 0.2rem;"></div>
            </div>
            <div style="background: var(--color-bg-card); padding: 1rem; border-radius: var(--radius-md); border: 1px solid var(--color-border);">
              <span style="font-size: 0.75rem; color: var(--color-text-muted); text-transform: uppercase;">Category</span>
              <div id="modalServiceCategory" style="font-size: 1.05rem; font-weight: 700; color: var(--color-gold); margin-top: 0.2rem;"></div>
            </div>
          </div>

          <div style="margin-bottom: 1.5rem;">
            <h5 style="font-size: 0.95rem; color: var(--color-gold-light); margin-bottom: 0.6rem; text-transform: uppercase; letter-spacing: 0.05em;">Auspicious Occasions</h5>
            <ul id="modalOccasionsList" style="list-style: disc; padding-left: 1.25rem; font-size: 0.9rem; color: var(--color-text-secondary); display: flex; flex-direction: column; gap: 0.35rem;"></ul>
          </div>

          <div style="margin-bottom: 1.5rem;">
            <h5 style="font-size: 0.95rem; color: var(--color-gold-light); margin-bottom: 0.6rem; text-transform: uppercase; letter-spacing: 0.05em;">Key Samagri (Ritual Items)</h5>
            <ul id="modalSamagriList" style="display: flex; flex-wrap: wrap; gap: 0.5rem;"></ul>
          </div>
        </div>

        <div class="modal-footer">
          <button class="btn btn-outline btn-sm" id="modalDismissBtn">Close</button>
          <button class="btn btn-primary btn-sm" id="modalToDownloadBtn" data-modal="download-modal">
            📱 Download App to Book
          </button>
        </div>
      </div>
    </div>
  `;
}

export function openServiceModal(service) {
  const overlay = document.getElementById('serviceModalOverlay');
  if (!overlay || !service) return;

  document.getElementById('modalServiceIcon').textContent = service.icon || '🕉️';
  document.getElementById('modalServiceTitle').textContent = service.title;
  document.getElementById('modalServiceSanskrit').textContent = service.sanskritName || '';
  document.getElementById('modalServiceDesc').textContent = service.description;
  document.getElementById('modalServiceDuration').textContent = service.duration || '2 - 3 Hours';
  document.getElementById('modalServiceCategory').textContent = service.category || 'Vedic Ceremony';

  // Populate occasions
  const occasionsList = document.getElementById('modalOccasionsList');
  occasionsList.innerHTML = '';
  (service.auspiciousOccasions || []).forEach(occ => {
    const li = document.createElement('li');
    li.textContent = occ;
    occasionsList.appendChild(li);
  });

  // Populate samagri
  const samagriList = document.getElementById('modalSamagriList');
  samagriList.innerHTML = '';
  (service.samagriHighlights || []).forEach(item => {
    const span = document.createElement('span');
    span.style.cssText = 'background: rgba(244, 163, 0, 0.1); border: 1px solid rgba(244, 163, 0, 0.25); color: var(--color-text-secondary); padding: 0.25rem 0.65rem; border-radius: var(--radius-sm); font-size: 0.8rem;';
    span.textContent = item;
    samagriList.appendChild(span);
  });

  overlay.classList.add('active');
  overlay.setAttribute('aria-hidden', 'false');
  document.body.style.overflow = 'hidden';
}

export function closeServiceModal() {
  const overlay = document.getElementById('serviceModalOverlay');
  if (overlay) {
    overlay.classList.remove('active');
    overlay.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }
}
