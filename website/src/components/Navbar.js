/**
 * Navigation Bar Component
 * Note: Contains NO "Book Now" buttons. The primary CTA is "Download App".
 */

export function createNavbar() {
  const navHtml = `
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
  `;

  return navHtml;
}

export function initNavbarEvents() {
  const navbar = document.getElementById('navbar');
  const hamburgerBtn = document.getElementById('hamburgerBtn');
  const mobileDrawer = document.getElementById('mobileDrawer');
  const navLinks = document.querySelectorAll('.nav-link, .mobile-nav-link');

  // Sticky navbar shadow on scroll
  window.addEventListener('scroll', () => {
    if (window.scrollY > 40) {
      navbar.classList.add('scrolled');
    } else {
      navbar.classList.remove('scrolled');
    }
  });

  // Toggle mobile drawer
  if (hamburgerBtn && mobileDrawer) {
    hamburgerBtn.addEventListener('click', () => {
      const isOpen = mobileDrawer.classList.contains('open');
      if (isOpen) {
        mobileDrawer.classList.remove('open');
        hamburgerBtn.classList.remove('open');
        hamburgerBtn.setAttribute('aria-expanded', 'false');
      } else {
        mobileDrawer.classList.add('open');
        hamburgerBtn.classList.add('open');
        hamburgerBtn.setAttribute('aria-expanded', 'true');
      }
    });

    // Close drawer when clicking any link
    navLinks.forEach(link => {
      link.addEventListener('click', () => {
        mobileDrawer.classList.remove('open');
        hamburgerBtn.classList.remove('open');
        hamburgerBtn.setAttribute('aria-expanded', 'false');
      });
    });
  }

  // Active section indicator on scroll (Scrollspy)
  const sections = document.querySelectorAll('section[id]');
  window.addEventListener('scroll', () => {
    const scrollY = window.pageYOffset;
    sections.forEach(current => {
      const sectionHeight = current.offsetHeight;
      const sectionTop = current.offsetTop - 120;
      const sectionId = current.getAttribute('id');
      const desktopLink = document.querySelector(`.nav-menu a[href*=${sectionId}]`);

      if (desktopLink) {
        if (scrollY > sectionTop && scrollY <= sectionTop + sectionHeight) {
          desktopLink.classList.add('active');
        } else {
          desktopLink.classList.remove('active');
        }
      }
    });
  });
}
