/**
 * About PujaSetu Section
 */

export function createAboutSection() {
  return `
    <section class="section section-alt" id="about">
      <div class="container">
        <div class="about-grid">
          <!-- Left: Narrative & Values -->
          <div>
            <span class="section-tag">About PujaSetu</span>
            <h2 class="section-title">
              A Sacred Bridge Connecting <span class="text-gold">Tradition with Technology</span>
            </h2>
            <div class="sacred-divider" style="margin-left: 0;"><span>ॐ</span></div>

            <p class="section-desc" style="margin-bottom: 1.25rem;">
              <strong>PujaSetu</strong> (पूजा सेतु — <em>"The Sacred Bridge"</em>) was envisioned to preserve the purity of ancient Vedic traditions while resolving modern spiritual challenges. In today's fast-paced world, finding a qualified Purohit who understands your ancestral rituals, speaks your mother tongue, and can guide your family through Vedic ceremonies can be arduous.
            </p>

            <p class="section-desc" style="margin-bottom: 1.75rem;">
              We provide a transparent, respectful platform where devotees can explore sacred ceremonies, understand their spiritual significance, and use our dedicated mobile app to connect directly with experienced Vedic scholars.
            </p>

            <div class="about-highlights">
              <div class="highlight-box">
                <div class="highlight-icon">🪔</div>
                <h4>Vedic Authenticity</h4>
                <p>Upholding Shastric vidhis and authentic Sanskrit mantras handed down through Gurukul traditions.</p>
              </div>

              <div class="highlight-box">
                <div class="highlight-icon">🏛️</div>
                <h4>Devotee Reverence</h4>
                <p>Ensuring transparent Dakshina guidelines, dignified offerings, and respectful ritual conduct.</p>
              </div>

              <div class="highlight-box">
                <div class="highlight-icon">📜</div>
                <h4>Complete Samagri Guidance</h4>
                <p>Clear itemized checklists of herbal samagri, dravyas, and ceremonial essentials.</p>
              </div>

              <div class="highlight-box">
                <div class="highlight-icon">📲</div>
                <h4>Mobile App Convenience</h4>
                <p>Effortlessly book ceremonies, track dates, and receive Panchang updates via your smartphone.</p>
              </div>
            </div>
          </div>

          <!-- Right: Sacred Philosophy Card -->
          <div>
            <div class="about-card-banner">
              <span class="section-tag" style="background: rgba(224, 178, 26, 0.2); color: var(--color-gold-light);">Our Sacred Pledge</span>
              <h3 style="font-size: 1.85rem; color: #FFF; margin: 1rem 0; line-height: 1.3;">
                "Preserving the Sanctity of Vedic Karma-Kanda in Every Home"
              </h3>
              <p style="font-size: 1rem; line-height: 1.8; color: var(--color-text-secondary); margin-bottom: 2rem;">
                Whether you are inaugurating a new house, seeking celestial harmony through Navgraha Shanti, or commemorating family milestones, PujaSetu bridges the gap between your devotion and certified ritual expertise.
              </p>

              <div style="background: rgba(18, 9, 5, 0.85); border: 1px solid var(--color-border); border-radius: var(--radius-md); padding: 1.5rem; margin-bottom: 2rem;">
                <h5 style="color: var(--color-gold-light); font-size: 0.95rem; margin-bottom: 0.5rem;">
                  Important App-Only Booking Model
                </h5>
                <p style="font-size: 0.875rem; color: var(--color-text-secondary); margin: 0; line-height: 1.6;">
                  To guarantee verified priest availability, timely communications, and direct calendar synchronization, <strong>all bookings are managed directly in the PujaSetu mobile app</strong>.
                </p>
              </div>

              <button class="btn btn-primary" data-modal="download-modal">
                📱 Get the PujaSetu App
              </button>
            </div>
          </div>
        </div>
      </div>
    </section>
  `;
}
