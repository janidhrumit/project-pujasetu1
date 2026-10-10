(function(){const a=document.createElement("link").relList;if(a&&a.supports&&a.supports("modulepreload"))return;for(const o of document.querySelectorAll('link[rel="modulepreload"]'))r(o);new MutationObserver(o=>{for(const i of o)if(i.type==="childList")for(const l of i.addedNodes)l.tagName==="LINK"&&l.rel==="modulepreload"&&r(l)}).observe(document,{childList:!0,subtree:!0});function t(o){const i={};return o.integrity&&(i.integrity=o.integrity),o.referrerPolicy&&(i.referrerPolicy=o.referrerPolicy),o.crossOrigin==="use-credentials"?i.credentials="include":o.crossOrigin==="anonymous"?i.credentials="omit":i.credentials="same-origin",i}function r(o){if(o.ep)return;o.ep=!0;const i=t(o);fetch(o.href,i)}})();function S(){return`
    <nav class="navbar" id="navbar">
      <div class="container nav-container">
        <a href="#home" class="brand-logo" aria-label="PujaSetu Home">
          <img src="/assets/images/app_logo.png" alt="PujaSetu Logo" onerror="this.src='/favicon.ico'; this.onerror=null;" />
          <div class="brand-logo-text">
            <span class="brand-title">PujaSetu</span>
            <span class="brand-sub">पूजा सेतु</span>
          </div>
        </a>

        <ul class="nav-menu" id="navMenu">
          <li><a href="#home" class="nav-link active">Home</a></li>
          <li><a href="#about" class="nav-link">About</a></li>
          <li><a href="#services" class="nav-link">Services</a></li>
          <li><a href="#how-it-works" class="nav-link">How It Works</a></li>
          <li><a href="#for-pandits" class="nav-link">For Pandits</a></li>
          <li><a href="#why-pujasetu" class="nav-link">Why PujaSetu</a></li>
          <li><a href="#faq" class="nav-link">FAQ</a></li>
          <li><a href="#contact" class="nav-link">Contact</a></li>
        </ul>

        <div class="nav-actions">
          <button class="btn btn-primary btn-sm nav-cta-desktop" id="navDownloadBtn" data-modal="download-modal">
            <span>📱 Download App</span>
          </button>

          <button class="hamburger-btn" id="hamburgerBtn" aria-label="Toggle navigation menu" aria-expanded="false">
            <span></span>
            <span></span>
            <span></span>
          </button>
        </div>
      </div>
    </nav>

    <!-- Mobile Drawer Menu -->
    <div class="mobile-drawer" id="mobileDrawer">
      <a href="#home" class="mobile-nav-link">Home</a>
      <a href="#about" class="mobile-nav-link">About PujaSetu</a>
      <a href="#services" class="mobile-nav-link">Puja Services</a>
      <a href="#how-it-works" class="mobile-nav-link">How It Works</a>
      <a href="#for-pandits" class="mobile-nav-link">For Pandits</a>
      <a href="#why-pujasetu" class="mobile-nav-link">Why PujaSetu</a>
      <a href="#download-app" class="mobile-nav-link">Download App</a>
      <a href="#faq" class="mobile-nav-link">FAQ</a>
      <a href="#contact" class="mobile-nav-link">Contact Us</a>

      <div style="margin-top: 1.5rem;">
        <button class="btn btn-primary" style="width: 100%;" data-modal="download-modal">
          📱 Download PujaSetu App
        </button>
      </div>
    </div>
  `}function P(){const e=document.getElementById("navbar"),a=document.getElementById("hamburgerBtn"),t=document.getElementById("mobileDrawer"),r=document.querySelectorAll(".nav-link, .mobile-nav-link");window.addEventListener("scroll",()=>{window.scrollY>40?e.classList.add("scrolled"):e.classList.remove("scrolled")}),a&&t&&(a.addEventListener("click",()=>{t.classList.contains("open")?(t.classList.remove("open"),a.classList.remove("open"),a.setAttribute("aria-expanded","false")):(t.classList.add("open"),a.classList.add("open"),a.setAttribute("aria-expanded","true"))}),r.forEach(i=>{i.addEventListener("click",()=>{t.classList.remove("open"),a.classList.remove("open"),a.setAttribute("aria-expanded","false")})}));const o=document.querySelectorAll("section[id]");window.addEventListener("scroll",()=>{const i=window.pageYOffset;o.forEach(l=>{const c=l.offsetHeight,u=l.offsetTop-120,s=l.getAttribute("id"),d=document.querySelector(`.nav-menu a[href*=${s}]`);d&&(i>u&&i<=u+c?d.classList.add("active"):d.classList.remove("active"))})})}const n={description:"PujaSetu is a sacred platform connecting Hindu devotees with qualified, experienced Vedic Pandits for religious ceremonies, rituals, and astrological consultations.",downloads:{androidPlayStore:"https://play.google.com/store/apps/details?id=com.pujasetu.app",iosAppStore:"https://apps.apple.com/app/pujasetu/id000000000"},contact:{inquiryEmail:"janidhoom61@gmail.com",coordinationEmail:"janidhoom61@gmail.com",phone:"+917861908681",workingHours:"Mon – Sat: 10:00 AM – 7:00 PM IST",location:"Ahmedabad, Gujrat, India"},social:{facebook:"https://facebook.com/pujasetu",instagram:"https://instagram.com/pujasetu",youtube:"https://youtube.com/@pujasetu",twitter:"https://twitter.com/pujasetu"}};function k(){const e=new Date().getFullYear();return`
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
              ${n.description}
            </p>
            <div style="font-size: 0.825rem; color: var(--color-gold); font-style: italic;">
              "यतो धर्मस्ततो जयः — Where there is Dharma, there is Victory."
            </div>
            
            <div class="social-links">
              <a href="${n.social.facebook}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="Facebook">f</a>
              <a href="${n.social.instagram}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="Instagram">📸</a>
              <a href="${n.social.youtube}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="YouTube">▶</a>
              <a href="${n.social.twitter}" target="_blank" rel="noopener noreferrer" class="social-btn" aria-label="X (Twitter)">𝕏</a>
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
            © ${e} PujaSetu Technologies. All sacred rights reserved.
          </div>
          <div style="display: flex; gap: 1.5rem; flex-wrap: wrap;">
            <a href="#about" style="color: var(--color-text-muted);">Privacy Policy</a>
            <a href="#about" style="color: var(--color-text-muted);">Terms of Service</a>
            <a href="#faq" style="color: var(--color-text-muted);">Booking Disclaimer</a>
          </div>
        </div>
      </div>
    </footer>
  `}function A(){return`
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
  `}function j(e){const a=document.getElementById("serviceModalOverlay");if(!a||!e)return;document.getElementById("modalServiceIcon").textContent=e.icon||"🕉️",document.getElementById("modalServiceTitle").textContent=e.title,document.getElementById("modalServiceSanskrit").textContent=e.sanskritName||"",document.getElementById("modalServiceDesc").textContent=e.description,document.getElementById("modalServiceDuration").textContent=e.duration||"2 - 3 Hours",document.getElementById("modalServiceCategory").textContent=e.category||"Vedic Ceremony";const t=document.getElementById("modalOccasionsList");t.innerHTML="",(e.auspiciousOccasions||[]).forEach(o=>{const i=document.createElement("li");i.textContent=o,t.appendChild(i)});const r=document.getElementById("modalSamagriList");r.innerHTML="",(e.samagriHighlights||[]).forEach(o=>{const i=document.createElement("span");i.style.cssText="background: rgba(244, 163, 0, 0.1); border: 1px solid rgba(244, 163, 0, 0.25); color: var(--color-text-secondary); padding: 0.25rem 0.65rem; border-radius: var(--radius-sm); font-size: 0.8rem;",i.textContent=o,r.appendChild(i)}),a.classList.add("active"),a.setAttribute("aria-hidden","false"),document.body.style.overflow="hidden"}function m(){const e=document.getElementById("serviceModalOverlay");e&&(e.classList.remove("active"),e.setAttribute("aria-hidden","true"),document.body.style.overflow="")}function z(){return`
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
            <a href="${n.downloads.androidPlayStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" style="justify-content: center;">
              <span class="store-icon">🤖</span>
              <div class="store-text">
                <small>Get It On (Placeholder)</small>
                <strong>Google Play Store</strong>
              </div>
            </a>

            <a href="${n.downloads.iosAppStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" style="justify-content: center;">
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
  `}function M(){const e=document.getElementById("downloadModalOverlay");e&&(e.classList.add("active"),e.setAttribute("aria-hidden","false"),document.body.style.overflow="hidden")}function v(){const e=document.getElementById("downloadModalOverlay");e&&(e.classList.remove("active"),e.setAttribute("aria-hidden","true"),document.body.style.overflow="")}function D(){return`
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
            <a href="mailto:${n.contact.inquiryEmail}" style="color: var(--color-saffron); font-weight: 700; font-size: 0.95rem;">
              ✉️ ${n.contact.inquiryEmail}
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
  `}function C(){const e=document.getElementById("panditModalOverlay");e&&(e.classList.add("active"),e.setAttribute("aria-hidden","false"),document.body.style.overflow="hidden")}function p(){const e=document.getElementById("panditModalOverlay");e&&(e.classList.remove("active"),e.setAttribute("aria-hidden","true"),document.body.style.overflow="")}function h(e,a="🔔"){let t=document.getElementById("toastContainer");t||(t=document.createElement("div"),t.id="toastContainer",t.className="toast-container",document.body.appendChild(t));const r=document.createElement("div");r.className="toast",r.innerHTML=`
    <span style="font-size: 1.25rem;">${a}</span>
    <span style="font-size: 0.9rem; font-weight: 500;">${e}</span>
  `,t.appendChild(r),setTimeout(()=>{r.style.opacity="0",r.style.transform="translateY(10px)",r.style.transition="all 0.3s ease",setTimeout(()=>{r.remove()},300)},4e3)}function B(){return`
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
  `}function E(){return`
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
  `}const b=[{id:"ganesh-puja",title:"Ganesh Puja",sanskritName:"श्री गणेश पूजन",category:"Auspicious Beginnings",duration:"1.5 – 2 Hours",icon:"🕉️",shortDesc:"Vighnaharta invocation for removing obstacles, welcoming prosperity, and blessing new ventures.",description:"Lord Ganesha is revered as the remover of all hurdles and the harbinger of intellect and prosperity. Performed before embarking on any major journey, business inauguration, or auspicious ceremony.",auspiciousOccasions:["New business opening","Before major rituals","Ganesh Chaturthi","Monthly Sankashti"],samagriHighlights:["Durva Grass (21 strands)","Red Hibiscus / Marigold","Fresh Modaks / Laddoo","Janeyu thread","Sindoor & Akshat"],appNote:"To check available Pandits, customize samagri, and schedule your Ganesh Puja, please download the PujaSetu mobile app."},{id:"satyanarayan-katha",title:"Satyanarayan Puja & Katha",sanskritName:"श्री सत्यनारायण कथा",category:"Family Well-being",duration:"2.5 – 3 Hours",icon:"✨",shortDesc:"Sacred recitation of Lord Vishnu’s glory bringing peace, harmony, and gratitude to the household.",description:"A timeless Vedic ritual performed by families to express gratitude to Lord Satyanarayan (an incarnation of Lord Vishnu) for blessings received, milestones attained, or for peace and health.",auspiciousOccasions:["Purnima (Full Moon)","Housewarming","Job promotion","Family milestones","Recovery from illness"],samagriHighlights:["Sheera (Suji Prasad with Panchamrut)","Tulsi Leaves","Banana Stems & Mango Leaves","Paan-Supari & Coconut","Chandan & Roli"],appNote:"To find experienced Purohits who recite the authentic Katha with Sanskrit verses and Hindi/regional explanations, use the PujaSetu app."},{id:"griha-pravesh",title:"Griha Pravesh Puja",sanskritName:"गृह प्रवेश एवं वास्तु शांति",category:"New Home & Sanctification",duration:"3 – 4 Hours",icon:"🪔",shortDesc:"Sanctifying your new home with Vastu Shanti, Navgraha Havan, and auspicious threshold rituals.",description:"Moving into a new dwelling requires aligning celestial energies and seeking the blessings of Kshetrapal and Vastu Purusha. Griha Pravesh clears stagnant vibrations and fills the space with divine light.",auspiciousOccasions:["Moving into a newly constructed house","Purchasing a resale home","Entering a renovated house on auspicious Muhurat"],samagriHighlights:["Copper Kalash with Nariyal","Fresh Cow Milk for boiling over ritual","Toran of Mango leaves","Navgraha Havan samagri","Ghee & Samidha wood"],appNote:"Discover certified Pandits specializing in Vastu calculation and complete Griha Pravesh rituals through the PujaSetu app."},{id:"wedding-puja",title:"Wedding Puja (Vivah Sanskar)",sanskritName:"वैदिक विवाह संस्कार",category:"Sacred Sanskar",duration:"4 – 6 Hours / Multi-day",icon:"💍",shortDesc:"Traditional Vedic matrimonial rites including Kanyadaan, Saptapadi, and Panigrahana.",description:"The sacred union of two souls bonded by seven sacred vows in front of Agni Devata. Our Pandits uphold the sanctity of ancient Vedic marriage shlokas, creating an unforgettable and blessed ceremony.",auspiciousOccasions:["Vedic Vivah","Sagan & Tilak","Haldi & Mehndi Puja","Ganesh Sthapana for weddings"],samagriHighlights:["Havan Kund with Sacred Samidha","Mangalsutra & Sindoor","Laja (Puffed rice for Laja Homa)","Saptapadi Betel Nuts","Garlands & Sacred Threads"],appNote:"Browse Pandits proficient in your regional wedding customs (North Indian, Gujarati, South Indian, Bengali) exclusively in the PujaSetu app."},{id:"navgraha-puja",title:"Navgraha Puja & Shanti",sanskritName:"नवग्रह शांति विधान",category:"Astrological Harmony",duration:"2 – 3 Hours",icon:"☀️",shortDesc:"Pacification of the nine planetary deities to alleviate doshas and restore planetary equilibrium.",description:"Planetary alignments heavily influence worldly endeavors. The Navgraha Shanti ritual pleases Surya, Chandra, Mangala, Budha, Guru, Shukra, Shani, Rahu, and Ketu to minimize adverse astrological transits.",auspiciousOccasions:["Graha Dosha resolution","Shani Sade Sati or Dhaiya","Birth chart transitions","Annual planetary harmony"],samagriHighlights:["Navadhanya (Nine sacred grains)","Nine colored cloths","Navgraha Yantra","Ghee, Camphor & Havan samagri","Specific planetary flowers"],appNote:"View experienced Vedic astrologers and ritual specialists for Navgraha Shanti on the PujaSetu mobile app."},{id:"rudrabhishek",title:"Maha Rudrabhishek",sanskritName:"महारुद्राभिषेक",category:"Shiva Aradhana",duration:"2 – 2.5 Hours",icon:"🔱",shortDesc:"Sacred ceremonial bathing of the Shiva Lingam with 11 Dravyas while chanting Sri Rudram.",description:"One of the most potent Vedic ceremonies dedicated to Lord Shiva. Chanting the sacred Namakam and Chamakam brings profound mental peace, protection against negative forces, and inner purity.",auspiciousOccasions:["Maha Shivratri","Mondays of Shravan month","Pradosham","Recovery from chronic health issues"],samagriHighlights:["Fresh Bilva (Belpatra) leaves (108)","Panchamrut (Milk, Curd, Ghee, Honey, Sugar)","Ganga Jal & Rose Water","Sugarcane juice","Vibhuti & Sandalwood"],appNote:"Schedule knowledgeable Purohits versed in Vedic Rudram recitation with full Samagri guidance inside the PujaSetu app."},{id:"havan-yagna",title:"Havan & Sacred Yagna",sanskritName:"वैदिक हवन एवं यज्ञ",category:"Vedic Fire Rituals",duration:"2 – 3 Hours",icon:"🔥",shortDesc:"Purifying the atmosphere and invoking deities through sacred Ahutis in consecrated Agni.",description:"Yagna is the central pivot of Vedic culture. Offering sacred herbal formulations into consecrated fire purifies the prana of your home, burns karmic burdens, and invokes prosperity and health.",auspiciousOccasions:["Birthdays & Anniversaries","New business setup","Seasonal transitions","Spiritual purification"],samagriHighlights:["Dry Mango Wood (Samidha)","Pure Desi Cow Ghee","Special Havan Samagri (Guggal, Loban, Herbs)","Dry Fruits & Black Sesame (Til)","Purnahuti Dry Coconut"],appNote:"The PujaSetu mobile app connects you with specialized Yagnik Pandits equipped with authentic Vedic procedures."},{id:"vastu-puja",title:"Vastu Shanti Puja",sanskritName:"वास्तु शांति पूजन",category:"Spatial Harmony",duration:"2.5 – 3.5 Hours",icon:"🏛️",shortDesc:"Harmonizing five elements (Panchamahabhuta) and rectifying architectural imbalances.",description:"Vastu Shanti addresses spatial energy blocks in residential apartments, independent homes, or commercial premises. It brings balance between earth, water, fire, air, and space for peace of mind.",auspiciousOccasions:["Pre-occupancy of buildings","Commercial office setups","Correction of structural Vastu faults","Before major renovations"],samagriHighlights:["Vastu Purusha Yantra","Copper & Silver coins","Navratna & Panchadhatu elements","Sacred earth from holy rivers","Mustard seeds & Havan wood"],appNote:"Use the PujaSetu app to discover Pandits certified in Vastu Shastra who analyze directions and perform the Shanti rite."},{id:"other-rituals",title:"Festival & Custom Sanskars",sanskritName:"अन्य वैदिक संस्कार व व्रत",category:"Traditional Observances",duration:"Varies by ritual",icon:"🌸",shortDesc:"Namkaran, Mundan, Janeu, Shradh / Tarpan, Chandi Path, Lakshmi Puja, and customized rituals.",description:"From the sixteen traditional Sanskars across life milestones to seasonal festivals like Diwali Lakshmi Puja, Navratri Chandi Path, and ancestral Pitru Paksha Tarpan, our platform covers every spiritual need.",auspiciousOccasions:["Child birth & naming (Namkaran)","First hair cutting (Mundan)","Sacred thread ceremony (Upanayana)","Annual Pitru Shradh"],samagriHighlights:["Ritual-specific samagri lists provided via app","Vedic scriptures and Stotras","Prasad essentials"],appNote:"Download the PujaSetu mobile app to explore the full catalog of over 50+ specialized Vedic rites."}];function L(){return`
    <section class="section" id="services">
      <div class="container">
        <!-- Section Header -->
        <div class="section-header">
          <span class="section-tag">Sacred Ceremonies</span>
          <h2 class="section-title">
            Explore Vedic <span class="text-gold">Puja Services</span>
          </h2>
          <div class="sacred-divider"><span>🪔</span></div>
          <p class="section-desc">
            Explore authentic Vedic rituals, discover their Shastric significance, and learn about recommended samagri. All Pandit bookings are completed exclusively inside the PujaSetu mobile app.
          </p>
        </div>

        <!-- Global Informational Notification Bar -->
        <div class="app-boundary-banner">
          <div class="app-boundary-content">
            <div class="app-boundary-icon">🕉️</div>
            <div class="app-boundary-text">
              <h4>Looking to book a Pandit for your ceremony?</h4>
              <p>
                Browse ritual details below. To schedule an experienced Purohit, pick your Muhurat, and confirm your booking, please download the PujaSetu mobile app.
              </p>
            </div>
          </div>
          <button class="btn btn-primary btn-sm" data-modal="download-modal">
            📱 Download App
          </button>
        </div>

        <!-- Services Grid -->
        <div class="services-grid" id="servicesGrid">
          ${b.map(a=>`
    <div class="card service-card" data-service-id="${a.id}">
      <div class="service-card-top">
        <div class="service-card-icon">${a.icon}</div>
        <span class="service-card-badge">${a.category}</span>
      </div>

      <h3 class="service-card-title">${a.title}</h3>
      <div class="service-card-sanskrit">${a.sanskritName}</div>
      <p class="service-card-desc">${a.shortDesc}</p>

      <div class="service-card-footer">
        <span class="service-card-duration">
          ⏱️ ${a.duration}
        </span>
        <button class="service-card-cta view-service-btn" data-service-id="${a.id}" aria-label="Learn about ${a.title}">
          Ritual Details & Samagri →
        </button>
      </div>
    </div>
  `).join("")}
        </div>

        <!-- Bottom Guidance Callout -->
        <div style="text-align: center; margin-top: 3.5rem; padding: 2rem; background: var(--color-bg-card); border-radius: var(--radius-lg); border: 1px dashed rgba(244, 163, 0, 0.3);">
          <h4 style="color: var(--color-gold-light); font-size: 1.2rem; margin-bottom: 0.5rem;">
            Need a Custom Ritual or Regional Sanskar?
          </h4>
          <p style="color: var(--color-text-secondary); max-width: 650px; margin: 0 auto 1.5rem auto; font-size: 0.95rem;">
            From Upanayana (Janeu) and Namkaran to Pitru Tarpan and Navchandi Yagna, our mobile app features 50+ specialized Vedic services with multi-lingual Pandits.
          </p>
          <button class="btn btn-secondary" data-modal="download-modal">
            📱 Open App to Discover All Pandits
          </button>
        </div>
      </div>
    </section>
  `}function H(){return`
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
  `}function I(){return`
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
  `}function F(){return`
    <section class="section section-alt" id="why-pujasetu">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Devotee Benefits</span>
          <h2 class="section-title">
            Why Choose <span class="text-gold">PujaSetu</span>
          </h2>
          <div class="sacred-divider"><span>🪔</span></div>
          <p class="section-desc">
            We combine reverent devotion with modern convenience to ensure your spiritual ceremonies are performed with utmost sanctity, clarity, and peace of mind.
          </p>
        </div>

        <div class="why-grid">
          ${[{icon:"🛡️",title:"Trusted Pandit Profiles",desc:"Transparent profiles highlighting educational lineage, Vedic Shakha, years in priestcraft, and authentic devotee community reviews."},{icon:"🔍",title:"Easy Puja Discovery",desc:"Browse by festival, family milestone, or astrological need with detailed ritual guidelines and recommended samagri checklists."},{icon:"📲",title:"Convenient Mobile Booking",desc:"Complete ceremony scheduling, date/time confirmation, and direct priest communication from your smartphone in minutes."},{icon:"🕉️",title:"Multiple Puja Services",desc:"Over 50+ ceremonies ranging from daily Havan and Griha Pravesh to sacred Sanskars, Navgraha Shanti, and festive pujas."},{icon:"✨",title:"Simple User Experience",desc:"Intuitive interface available in multiple regional languages, designed to make spiritual planning effortless for every generation."},{icon:"📍",title:"Location-Based Discovery",desc:"Find qualified Pandits residing near your neighborhood for punctual arrival, regional customs alignment, and seamless home visits."}].map(t=>`
    <div class="card why-card">
      <div class="why-icon">${t.icon}</div>
      <h4>${t.title}</h4>
      <p>${t.desc}</p>
    </div>
  `).join("")}
        </div>
      </div>
    </section>
  `}function q(){return`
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
                <a href="${n.downloads.androidPlayStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" id="downloadAndroidBtn">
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

                <a href="${n.downloads.iosAppStore}" target="_blank" rel="noopener noreferrer" class="store-badge-btn" id="downloadIosBtn">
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
  `}const V=[{question:"Can I book a Pandit directly from this website?",answer:"No. The PujaSetu website is an informational portal designed to introduce our services and rituals. All Pandit discovery, availability verification, date/time scheduling, and booking confirmations are completed exclusively inside the PujaSetu mobile application to provide real-time updates and direct communication."},{question:"How do I book a Pandit for my puja or ceremony?",answer:"Booking is very easy in 3 steps: 1) Download the PujaSetu mobile app on your smartphone, 2) Explore available Pandits filtered by ritual, language, and city, and 3) Choose your preferred Muhurat and confirm your booking directly with the Pandit inside the app."},{question:"How does PujaSetu ensure authentic and qualified Pandits?",answer:"Every Pandit on PujaSetu creates a detailed Vedic profile detailing their Gurukul or traditional lineage, Veda specialization, years of ritual experience, and languages spoken. Devotees can read genuine community reviews and ratings before choosing the right priest for their family."},{question:"Can I find a Pandit who speaks my regional language?",answer:"Yes! The PujaSetu mobile app allows you to filter Pandits by languages spoken—including Hindi, Gujarati, Marathi, Sanskrit, Bengali, Tamil, Telugu, Kannada, and English—ensuring that rituals and sacred mantras are explained clearly to your family."},{question:"What about Puja Samagri (ritual items)? Who arranges them?",answer:"In the PujaSetu mobile app, you have complete flexibility: you can view an itemized checklist of authentic Vedic samagri required for your ceremony to arrange yourself, or request the Pandit to bring the consecrated samagri kit."},{question:"How is the Dakshina (fee) determined and paid?",answer:"PujaSetu upholds dignity and transparency in sacred traditions. Pandits clearly list their customary Dakshina guidelines for each ceremony in the app. Devotees have full visibility with no hidden surcharges."},{question:"I am a Vedic Pandit. How do I register or join PujaSetu?",answer:'We warmly welcome qualified Vedic Purohits, Jyotish Acharyas, and ritual specialists! Click the "For Pandits" section on this website or download the PujaSetu app to initiate your profile creation, submit your credentials, and start receiving ritual requests.'},{question:"Is the PujaSetu mobile app free to download?",answer:"Yes, downloading the PujaSetu mobile app is completely free on Android and iOS. You can explore daily Hindu Panchang, Muhurat calculations, and browse Pandits without any upfront fee."}];function N(){return`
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
          ${V.map((a,t)=>`
    <div class="faq-item ${t===0?"active":""}">
      <button class="faq-question" aria-expanded="${t===0?"true":"false"}" aria-controls="faq-ans-${t}">
        <span>${a.question}</span>
        <span class="faq-icon">+</span>
      </button>
      <div class="faq-answer" id="faq-ans-${t}">
        <p>${a.answer}</p>
      </div>
    </div>
  `).join("")}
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
  `}function T(){const e=document.querySelectorAll(".faq-item");e.forEach(a=>{const t=a.querySelector(".faq-question");t&&t.addEventListener("click",()=>{const r=a.classList.contains("active");e.forEach(o=>{if(o!==a){o.classList.remove("active");const i=o.querySelector(".faq-question");i&&i.setAttribute("aria-expanded","false")}}),r?(a.classList.remove("active"),t.setAttribute("aria-expanded","false")):(a.classList.add("active"),t.setAttribute("aria-expanded","true"))})})}function O(){return`
    <section class="section" id="contact">
      <div class="container">
        <div class="section-header">
          <span class="section-tag">Devotee & Pandit Support</span>
          <h2 class="section-title">
            Connect With <span class="text-gold">PujaSetu</span>
          </h2>
          <div class="sacred-divider"><span>🕉️</span></div>
          <p class="section-desc">
            Whether you have questions about ceremony vidhis, need app assistance, or wish to register as a Vedic Purohit, our seva team is at your service.
          </p>
        </div>

        <div class="contact-grid">
          <!-- Left: Contact Details & Hours -->
          <div>
            <h3 style="font-size: 1.6rem; color: #FFF; margin-bottom: 1rem;">
              We Welcome Your Questions & Feedback
            </h3>
            <p style="font-size: 1rem; color: var(--color-text-secondary); line-height: 1.7; margin-bottom: 2rem;">
              Reach out to our spiritual coordination team. For booking ceremonies or finding nearby Pandits, please use the <strong>PujaSetu Mobile App</strong>.
            </p>

            <div class="contact-info-list">
              <!-- Item 1: Coordination Desk -->
              <div class="contact-info-item">
                <div class="contact-info-icon">✉️</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Coordination Desk</div>
                  <a href="mailto:${n.contact.coordinationEmail}" style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${n.contact.coordinationEmail}
                  </a>
                </div>
              </div>

              <!-- Item 3: Phone Placeholder -->
              <div class="contact-info-item">
                <div class="contact-info-icon">📞</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Helpline (Placeholder)</div>
                  <a href="tel:${n.contact.phone}" style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${n.contact.phone}
                  </a>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); margin-top: 2px;">
                    ${n.contact.workingHours}
                  </div>
                </div>
              </div>

              <!-- Item 4: Location -->
              <div class="contact-info-item">
                <div class="contact-info-icon">📍</div>
                <div>
                  <div style="font-size: 0.8rem; color: var(--color-text-muted); text-transform: uppercase;">Sacred Headquarters</div>
                  <div style="color: var(--color-gold-light); font-size: 1.05rem; font-weight: 600;">
                    ${n.contact.location}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Right: Interactive Inquiry Form -->
          <div>
            <form class="contact-form" id="contactForm" novalidate>
              <h4 style="font-size: 1.35rem; color: var(--color-gold-light); margin-bottom: 0.5rem;">
                Send an Inquiry
              </h4>
              <p style="font-size: 0.85rem; color: var(--color-text-muted); margin-bottom: 1.5rem;">
                Fill in your details below and our team will get back to you promptly.
              </p>

              <div class="form-group">
                <label class="form-label" for="contactName">Your Full Name *</label>
                <input type="text" id="contactName" class="form-control" placeholder="e.g. Ramesh Chandra Sharma" required />
              </div>

              <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                <div class="form-group">
                  <label class="form-label" for="contactEmail">Email Address *</label>
                  <input type="email" id="contactEmail" class="form-control" placeholder="ramesh@example.com" required />
                </div>
                <div class="form-group">
                  <label class="form-label" for="contactPhone">Phone Number</label>
                  <input type="tel" id="contactPhone" class="form-control" placeholder="+91 98765 43210" />
                </div>
              </div>

              <div class="form-group">
                <label class="form-label" for="contactTopic">Inquiry Category</label>
                <select id="contactTopic" class="form-control">
                  <option value="general">General Question about PujaSetu</option>
                  <option value="pandit-join">I want to join PujaSetu as a Pandit</option>
                  <option value="app-help">Help with the PujaSetu Mobile App</option>
                  <option value="feedback">Feedback & Suggestions</option>
                </select>
              </div>

              <div class="form-group">
                <label class="form-label" for="contactMessage">Your Message *</label>
                <textarea id="contactMessage" class="form-control" placeholder="Please write your inquiry here..." required></textarea>
              </div>

              <button type="submit" class="btn btn-primary" style="width: 100%;">
                ✉️ Send Message
              </button>
            </form>
          </div>
        </div>
      </div>
    </section>
  `}function R(){const e=document.getElementById("contactForm");e&&e.addEventListener("submit",a=>{var i,l,c;a.preventDefault();const t=(i=document.getElementById("contactName"))==null?void 0:i.value.trim(),r=(l=document.getElementById("contactEmail"))==null?void 0:l.value.trim(),o=(c=document.getElementById("contactMessage"))==null?void 0:c.value.trim();if(!t||!r||!o){h("Please complete all required fields (*)","⚠️");return}h("Thank you! Your message has been received. Our team will contact you shortly.","🙏"),e.reset()})}function y(){const e=document.getElementById("app");e&&(e.innerHTML=`
    <div class="site-wrapper">
      ${S()}

      <main>
        ${B()}
        ${E()}
        ${L()}
        ${H()}
        ${I()}
        ${F()}
        ${q()}
        ${N()}
        ${O()}
      </main>

      ${k()}

      <!-- Modals Container -->
      ${A()}
      ${z()}
      ${D()}
    </div>
  `,P(),T(),R(),$())}function $(){document.querySelectorAll(".view-service-btn, .service-card").forEach(s=>{s.addEventListener("click",d=>{const g=d.target.closest("[data-service-id]");if(!g)return;const w=g.getAttribute("data-service-id"),f=b.find(x=>x.id===w);f&&j(f)})});const e=document.getElementById("closeServiceModalBtn"),a=document.getElementById("modalDismissBtn"),t=document.getElementById("serviceModalOverlay");e&&e.addEventListener("click",m),a&&a.addEventListener("click",m),t&&t.addEventListener("click",s=>{s.target===t&&m()}),document.querySelectorAll('[data-modal="download-modal"]').forEach(s=>{s.addEventListener("click",d=>{d.preventDefault(),m(),M()})});const r=document.getElementById("closeDownloadModalBtn"),o=document.getElementById("downloadModalOverlay");r&&r.addEventListener("click",v),o&&o.addEventListener("click",s=>{s.target===o&&v()}),document.querySelectorAll('[data-modal="pandit-modal"]').forEach(s=>{s.addEventListener("click",d=>{d.preventDefault(),C()})});const i=document.getElementById("closePanditModalBtn"),l=document.getElementById("modalDismissPanditBtn"),c=document.getElementById("panditModalOverlay");i&&i.addEventListener("click",p),l&&l.addEventListener("click",p),c&&c.addEventListener("click",s=>{s.target===c&&p()});const u=document.getElementById("copyAppShareLinkBtn");u&&u.addEventListener("click",()=>{const s=window.location.origin+"#download-app";navigator.clipboard.writeText(s).then(()=>{h("App link copied to clipboard!","📋")}).catch(()=>{h("Download link: "+s,"📱")})}),window.addEventListener("keydown",s=>{s.key==="Escape"&&(m(),v(),p())})}document.readyState==="loading"?document.addEventListener("DOMContentLoaded",y):y();
