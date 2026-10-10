/**
 * Main Application Script for PujaSetu Website
 * Orchestrates layout mounting, modal controllers, and user interactions.
 */

// Stylesheets
import './styles/variables.css';
import './styles/reset.css';
import './styles/components.css';
import './styles/main.css';

// Components
import { createNavbar, initNavbarEvents } from './components/Navbar.js';
import { createFooter } from './components/Footer.js';
import { createServiceModal, openServiceModal, closeServiceModal } from './components/ServiceModal.js';
import { createDownloadModal, openDownloadModal, closeDownloadModal } from './components/DownloadModal.js';
import { createPanditModal, openPanditModal, closePanditModal } from './components/PanditModal.js';
import { showToast } from './components/Toast.js';

// Sections
import { createHeroSection } from './sections/Hero.js';
import { createAboutSection } from './sections/About.js';
import { createServicesSection } from './sections/Services.js';
import { createHowItWorksSection } from './sections/HowItWorks.js';
import { createForPanditsSection } from './sections/ForPandits.js';
import { createWhyPujaSetuSection } from './sections/WhyPujaSetu.js';
import { createDownloadAppSection } from './sections/DownloadApp.js';
import { createFAQSection, initFAQEvents } from './sections/FAQ.js';
import { createContactSection, initContactEvents } from './sections/Contact.js';

// Data
import { PUJA_SERVICES } from './data/servicesData.js';

function renderApp() {
  const appRoot = document.getElementById('app');
  if (!appRoot) return;

  appRoot.innerHTML = `
    <div class="site-wrapper">
      ${createNavbar()}

      <main>
        ${createHeroSection()}
        ${createAboutSection()}
        ${createServicesSection()}
        ${createHowItWorksSection()}
        ${createForPanditsSection()}
        ${createWhyPujaSetuSection()}
        ${createDownloadAppSection()}
        ${createFAQSection()}
        ${createContactSection()}
      </main>

      ${createFooter()}

      <!-- Modals Container -->
      ${createServiceModal()}
      ${createDownloadModal()}
      ${createPanditModal()}
    </div>
  `;

  // Initialize section interactions
  initNavbarEvents();
  initFAQEvents();
  initContactEvents();
  bindGlobalEvents();
}

function bindGlobalEvents() {
  // 1. Service Card Click -> Open Service Detail Modal
  document.querySelectorAll('.view-service-btn, .service-card').forEach(elem => {
    elem.addEventListener('click', (e) => {
      // Prevent double firing if clicking button inside card
      const target = e.target.closest('[data-service-id]');
      if (!target) return;
      
      const serviceId = target.getAttribute('data-service-id');
      const service = PUJA_SERVICES.find(s => s.id === serviceId);
      if (service) {
        openServiceModal(service);
      }
    });
  });

  // 2. Service Modal Close Buttons
  const closeServiceModalBtn = document.getElementById('closeServiceModalBtn');
  const modalDismissBtn = document.getElementById('modalDismissBtn');
  const serviceModalOverlay = document.getElementById('serviceModalOverlay');

  if (closeServiceModalBtn) closeServiceModalBtn.addEventListener('click', closeServiceModal);
  if (modalDismissBtn) modalDismissBtn.addEventListener('click', closeServiceModal);
  if (serviceModalOverlay) {
    serviceModalOverlay.addEventListener('click', (e) => {
      if (e.target === serviceModalOverlay) closeServiceModal();
    });
  }

  // 3. Download Modal Triggers
  document.querySelectorAll('[data-modal="download-modal"]').forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      // If service modal was open, close it first
      closeServiceModal();
      openDownloadModal();
    });
  });

  // Download Modal Close Buttons
  const closeDownloadModalBtn = document.getElementById('closeDownloadModalBtn');
  const downloadModalOverlay = document.getElementById('downloadModalOverlay');
  if (closeDownloadModalBtn) closeDownloadModalBtn.addEventListener('click', closeDownloadModal);
  if (downloadModalOverlay) {
    downloadModalOverlay.addEventListener('click', (e) => {
      if (e.target === downloadModalOverlay) closeDownloadModal();
    });
  }

  // 4. Pandit Modal Triggers
  document.querySelectorAll('[data-modal="pandit-modal"]').forEach(btn => {
    btn.addEventListener('click', (e) => {
      e.preventDefault();
      openPanditModal();
    });
  });

  // Pandit Modal Close Buttons
  const closePanditModalBtn = document.getElementById('closePanditModalBtn');
  const modalDismissPanditBtn = document.getElementById('modalDismissPanditBtn');
  const panditModalOverlay = document.getElementById('panditModalOverlay');
  if (closePanditModalBtn) closePanditModalBtn.addEventListener('click', closePanditModal);
  if (modalDismissPanditBtn) modalDismissPanditBtn.addEventListener('click', closePanditModal);
  if (panditModalOverlay) {
    panditModalOverlay.addEventListener('click', (e) => {
      if (e.target === panditModalOverlay) closePanditModal();
    });
  }

  // 5. Copy App Link in Download Modal
  const copyBtn = document.getElementById('copyAppShareLinkBtn');
  if (copyBtn) {
    copyBtn.addEventListener('click', () => {
      const shareUrl = window.location.origin + '#download-app';
      navigator.clipboard.writeText(shareUrl).then(() => {
        showToast('App link copied to clipboard!', '📋');
      }).catch(() => {
        showToast('Download link: ' + shareUrl, '📱');
      });
    });
  }

  // 6. Global Escape key closes all modals
  window.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
      closeServiceModal();
      closeDownloadModal();
      closePanditModal();
    }
  });
}

// Kickstart on DOM ready
if (document.readyState === 'loading') {
  document.addEventListener('DOMContentLoaded', renderApp);
} else {
  renderApp();
}
