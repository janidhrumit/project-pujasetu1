/**
 * Hero Section
 * 
 * CRITICAL RULE:
 * Primary CTA: "Download PujaSetu App"
 * Secondary CTA: "Explore Services"
 * Absolutely NO "Book Now" buttons.
 */

export function createHeroSection() {
  return `
    <section class="hero-section" id="home">
      <div class="hero-bg-glow"></div>
      
      <div class="container">
        <div class="hero-grid">
          <!-- Left: Headline & CTAs -->
          <div class="hero-content">
            <div class="hero-eyebrow">
              <span class="diya-icon">🪔</span>
              <span>Sanatana Dharma • Sacred Rituals</span>
            </div>

            <h1 class="hero-headline">
              Find the Right Pandit <span>for Your Sacred Puja</span>
            </h1>

            <p class="hero-subtext">
              PujaSetu helps devotees discover and connect with qualified, experienced Vedic Pandits for religious ceremonies, home sanctifications, astrological consultations, and life milestones.
            </p>

            <!-- Conversion CTAs: Main conversion is DOWNLOAD APP -->
            <div class="hero-ctas">
              <button class="btn btn-primary btn-lg" data-modal="download-modal" id="heroDownloadBtn">
                <span>📱 Download PujaSetu App</span>
              </button>

              <a href="#services" class="btn btn-secondary btn-lg">
                <span>✨ Explore Services</span>
              </a>
            </div>

            <!-- Informational Boundary Tag -->
            <div style="font-size: 0.85rem; color: var(--color-gold); display: flex; align-items: center; gap: 0.5rem; margin-bottom: 2rem;">
              <span>ℹ️</span>
              <span>Ceremony scheduling and Pandit bookings are completed safely inside our mobile application.</span>
            </div>

            <!-- Trust Metrics -->
            <div class="hero-stats">
              <div class="stat-item">
                <span class="stat-number">50+</span>
                <span class="stat-label">Vedic Rituals</span>
              </div>
              <div class="stat-item">
                <span class="stat-number">Verified</span>
                <span class="stat-label">Purohit Profiles</span>
              </div>
              <div class="stat-item">
                <span class="stat-number">100%</span>
                <span class="stat-label">Transparent Dakshina</span>
              </div>
            </div>
          </div>

          <!-- Right: Visual App Mockup Preview -->
          <div class="hero-visual">
            <div class="hero-phone-mockup">
              <div class="phone-screen">
                <!-- Phone Header -->
                <div class="phone-header">
                  <div style="display: flex; align-items: center; gap: 0.5rem;">
                    <span style="font-size: 1.1rem;">🪔</span>
                    <span style="font-size: 0.85rem; font-weight: 700; color: #FFF;">PujaSetu</span>
                  </div>
                  <span class="phone-badge">Mobile App</span>
                </div>

                <!-- Phone Body Content -->
                <div class="phone-content">
                  <div style="background: rgba(244, 163, 0, 0.15); border-radius: 10px; padding: 0.75rem; border: 1px solid rgba(244, 163, 0, 0.25);">
                    <small style="color: var(--color-gold-light); font-size: 0.65rem; text-transform: uppercase;">Auspicious Muhurat</small>
                    <div style="font-size: 0.85rem; font-weight: 700; color: #FFF; margin-top: 2px;">Shukla Paksha Panchami</div>
                    <small style="color: var(--color-text-muted); font-size: 0.7rem;">Abhijit Muhurat: 11:45 AM – 12:35 PM</small>
                  </div>

                  <!-- Mini Pandit Profile Card -->
                  <div class="phone-card-mini">
                    <div class="phone-avatar">🕉️</div>
                    <div class="phone-avatar-text">
                      <h5>Acharya Sharma</h5>
                      <p>Rigveda • 18 Yrs Experience</p>
                      <div style="font-size: 0.7rem; color: var(--color-gold); margin-top: 2px;">★ 4.9 (124 reviews)</div>
                    </div>
                  </div>

                  <!-- Mini Pandit Profile Card 2 -->
                  <div class="phone-card-mini">
                    <div class="phone-avatar" style="background: linear-gradient(135deg, #E0B21A, #A01C1C);">🪔</div>
                    <div class="phone-avatar-text">
                      <h5>Pandit Shastriji</h5>
                      <p>Vastu & Vivah Specialist</p>
                      <div style="font-size: 0.7rem; color: var(--color-gold); margin-top: 2px;">★ 5.0 (98 reviews)</div>
                    </div>
                  </div>

                  <div class="phone-cta-mini">
                    Book & Chat Directly in App →
                  </div>
                </div>
              </div>
            </div>

            <!-- Floating Highlights -->
            <div class="floating-badge floating-badge-1">
              <span style="font-size: 1.5rem;">🌟</span>
              <div>
                <strong style="font-size: 0.85rem; color: #FFF; display: block;">Certified Pandits</strong>
                <small style="font-size: 0.75rem; color: var(--color-gold);">Gurukul Trained</small>
              </div>
            </div>

            <div class="floating-badge floating-badge-2">
              <span style="font-size: 1.5rem;">📜</span>
              <div>
                <strong style="font-size: 0.85rem; color: #FFF; display: block;">Custom Samagri List</strong>
                <small style="font-size: 0.75rem; color: var(--color-gold);">Authentic Vedic Items</small>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  `;
}
