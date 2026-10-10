/**
 * How It Works Section
 * 
 * 3-Step Process:
 * 01 - Explore Puja Services
 * 02 - Download PujaSetu App
 * 03 - Find a Pandit & Book Through the App
 */

export function createHowItWorksSection() {
  return `
    <section class="section section-alt" id="how-it-works">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Simple 3-Step Process</span>
          <h2 class="section-title">
            How PujaSetu <span class="text-gold">Works</span>
          </h2>
          <div class="sacred-divider"><span>✦</span></div>
          <p class="section-desc">
            We make spiritual ceremonies seamless and authentic. Explore our rituals online, then complete your booking within our dedicated mobile application.
          </p>
        </div>

        <div class="steps-timeline">
          <!-- Step 01 -->
          <div class="step-card">
            <div class="step-number">01</div>
            <h3 class="step-title">Explore Puja Services</h3>
            <p class="step-desc">
              Browse ritual traditions, learn about Shastric vidhis, understand auspicious timings, and review recommended samagri checklists directly on our website or app.
            </p>
            <div style="margin-top: 1.5rem; font-size: 0.8rem; color: var(--color-gold); font-weight: 600;">
              ✓ 50+ Vedic Ceremonies
            </div>
          </div>

          <!-- Step 02 -->
          <div class="step-card">
            <div class="step-number">02</div>
            <h3 class="step-title">Download PujaSetu App</h3>
            <p class="step-desc">
              Install the official PujaSetu mobile app on your Android or iOS device. Set your location, select your preferred mother tongue, and access daily Panchang.
            </p>
            <div style="margin-top: 1.5rem;">
              <button class="btn btn-primary btn-sm" data-modal="download-modal">
                📱 Get App Free
              </button>
            </div>
          </div>

          <!-- Step 03 -->
          <div class="step-card">
            <div class="step-number">03</div>
            <h3 class="step-title">Find Pandit & Book In-App</h3>
            <p class="step-desc">
              Search verified Purohit profiles, check qualifications, choose your auspicious Muhurat date and time, and confirm your ceremony booking inside the mobile application.
            </p>
            <div style="margin-top: 1.5rem; font-size: 0.8rem; color: var(--color-saffron); font-weight: 600;">
              🔒 Secure In-App Booking
            </div>
          </div>
        </div>

        <!-- In-App Reassurance Card -->
        <div style="margin-top: 3.5rem; background: rgba(244, 163, 0, 0.08); border: 1px solid rgba(244, 163, 0, 0.25); border-radius: var(--radius-lg); padding: 1.75rem 2.25rem; display: flex; align-items: center; justify-content: space-between; gap: 2rem; flex-wrap: wrap;">
          <div style="display: flex; align-items: center; gap: 1.25rem;">
            <span style="font-size: 2.2rem;">🕉️</span>
            <div>
              <h4 style="color: var(--color-gold-light); font-size: 1.1rem; margin-bottom: 0.25rem;">
                Why does booking happen exclusively in the mobile app?
              </h4>
              <p style="color: var(--color-text-secondary); font-size: 0.9rem; margin: 0;">
                The mobile app enables real-time Pandit availability sync, live chat, instant Muhurat notifications, and encrypted payment handling for your peace of mind.
              </p>
            </div>
          </div>
          <button class="btn btn-secondary btn-sm" data-modal="download-modal">
            Download App Now →
          </button>
        </div>
      </div>
    </section>
  `;
}
