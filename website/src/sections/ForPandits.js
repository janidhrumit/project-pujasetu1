/**
 * For Pandits Section
 * Explains benefits for Vedic priests and directs them to the upcoming Pandit portal / app onboarding.
 */

export function createForPanditsSection() {
  return `
    <section class="section" id="for-pandits">
      <div class="container">
        <div class="pandits-banner">
          <div class="pandits-grid">
            <!-- Left: Value proposition for priests -->
            <div>
              <span class="section-tag" style="background: rgba(224, 178, 26, 0.2); color: var(--color-gold-light);">
                Purohit & Acharya Portal
              </span>
              <h2 style="font-size: clamp(2rem, 3.5vw, 2.75rem); color: #FFF; margin: 1rem 0 1.25rem 0; line-height: 1.2;">
                Empowering Vedic Pandits with <span class="text-gold">Digital Respect & Reach</span>
              </h2>
              <p style="font-size: 1.05rem; color: var(--color-text-secondary); line-height: 1.7; margin-bottom: 2rem;">
                Are you an experienced Vedic Pandit, Shastri, or Jyotish Acharya? PujaSetu provides you with a dignified platform to expand your spiritual reach, connect with devout families in your city, and manage your ceremonial calendar effortlessly.
              </p>

              <!-- Pandit Benefits Grid -->
              <div class="pandit-benefits-list">
                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Create Your Pandit Profile:</strong> Highlight Gurukul pedigree, Veda shakha, and years of experience.</span>
                </div>

                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Manage Your Availability:</strong> Set your free days, time slots, and travel radius seamlessly.</span>
                </div>

                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Receive Booking Requests:</strong> Review puja inquiries and devotee requirements directly in-app.</span>
                </div>

                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Manage Your Services:</strong> List your specialized rituals, havan ceremonies, and custom sanskars.</span>
                </div>

                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Connect With Devotees:</strong> Direct in-app communication for samagri guidance and muhurat coordination.</span>
                </div>

                <div class="benefit-item">
                  <span class="benefit-check">✦</span>
                  <span><strong>Transparent Dakshina Records:</strong> Maintain an organized history of ceremonies and Dakshina offerings.</span>
                </div>
              </div>

              <div style="display: flex; gap: 1rem; flex-wrap: wrap; margin-top: 2rem;">
                <button class="btn btn-primary" id="joinPanditBtn" data-modal="pandit-modal">
                  🪔 Join PujaSetu as a Pandit
                </button>
                <button class="btn btn-secondary" data-modal="download-modal">
                  📱 Download App (Priest Companion)
                </button>
              </div>
            </div>

            <!-- Right: Priest Experience Preview Card -->
            <div style="display: flex; justify-content: center;">
              <div style="background: rgba(24, 12, 7, 0.85); border: 1px solid rgba(244, 163, 0, 0.35); border-radius: var(--radius-xl); padding: 2.5rem 2rem; width: 100%; max-width: 380px; box-shadow: 0 15px 40px rgba(0, 0, 0, 0.6);">
                <div style="text-align: center; margin-bottom: 1.75rem;">
                  <div style="width: 76px; height: 76px; border-radius: var(--radius-full); background: linear-gradient(135deg, var(--color-saffron), var(--color-deep-red)); display: flex; align-items: center; justify-content: center; font-size: 2.2rem; margin: 0 auto 1rem auto; box-shadow: 0 0 20px rgba(244, 163, 0, 0.35);">
                    🕉️
                  </div>
                  <h4 style="font-size: 1.25rem; color: var(--color-text-primary); margin-bottom: 0.25rem;">
                    PujaSetu Pandit App
                  </h4>
                  <span style="font-size: 0.8rem; color: var(--color-gold); text-transform: uppercase; letter-spacing: 0.1em; font-weight: 600;">
                    Vedic Priest Portal
                  </span>
                </div>

                <div style="display: flex; flex-direction: column; gap: 0.85rem; font-size: 0.875rem;">
                  <div style="background: rgba(255, 255, 255, 0.04); padding: 0.85rem; border-radius: var(--radius-md); border-left: 3px solid var(--color-saffron);">
                    <div style="color: var(--color-gold-light); font-weight: 600;">📅 Upcoming Ceremony</div>
                    <div style="color: var(--color-text-primary); margin-top: 2px;">Satyanarayan Katha • 10:00 AM</div>
                  </div>

                  <div style="background: rgba(255, 255, 255, 0.04); padding: 0.85rem; border-radius: var(--radius-md); border-left: 3px solid var(--color-gold);">
                    <div style="color: var(--color-gold-light); font-weight: 600;">📍 Location Radius</div>
                    <div style="color: var(--color-text-primary); margin-top: 2px;">Serving within 15 km of your temple</div>
                  </div>

                  <div style="background: rgba(255, 255, 255, 0.04); padding: 0.85rem; border-radius: var(--radius-md); border-left: 3px solid var(--color-success);">
                    <div style="color: var(--color-gold-light); font-weight: 600;">🤝 Direct In-App Chat</div>
                    <div style="color: var(--color-text-primary); margin-top: 2px;">Consult devotees on Muhurat & Samagri</div>
                  </div>
                </div>

                <div style="margin-top: 1.75rem; text-align: center;">
                  <small style="color: var(--color-text-muted); font-size: 0.75rem;">
                    *Registration and verification handled inside the mobile app.
                  </small>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  `;
}
