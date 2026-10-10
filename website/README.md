# PujaSetu Website 🪔

This directory contains the independent, promotional website for **PujaSetu** (पूजा सेतु).

> [!IMPORTANT]
> **Strict Booking Boundary**:
> The PujaSetu website is strictly an educational, promotional, and discovery portal. Users cannot book Pandits or process payments directly on the website.
> **All Pandit bookings and scheduling must be completed inside the PujaSetu Mobile Application.**

---

## Key Features

- **Spiritual & Modern Aesthetic**: Premium Hindu-inspired theme with Saffron (`#F4A300`), Gold (`#E0B21A`), Deep Red/Vermilion (`#8B1A1A`), and warm sandalwood dark backgrounds.
- **Informative Ritual Catalog**: Detailed guides for over 9 major Vedic ceremony categories with Shastric significance, occasions, and samagri checklists.
- **Clear App Redirection**: Clicking any service card opens an informational modal with a clear message guiding users to download the mobile app for scheduling.
- **Priest Portal (For Pandits)**: Highlights benefits for Vedic priests wishing to join PujaSetu and guides them to the companion mobile application.
- **Dedicated Download Section**: Prominent download actions for Android and iOS, featuring direct store link placeholders and an instant scan QR code.
- **FAQ & Support**: Comprehensive accordion answering key devotee and priest queries, plus a contact inquiry form.
- **100% Responsive**: Tailored layouts for Desktop, Laptop, Tablet, and Mobile with a dedicated hamburger navigation drawer.
- **Zero Impact on Flutter App**: Completely decoupled from `lib/`, `android/`, `ios/`, and Flutter's web build.

---

## Directory Structure

```text
website/
├── public/
│   └── assets/
│       └── images/              # Static assets (app_logo.png, etc.)
├── src/
│   ├── components/
│   │   ├── Navbar.js            # Sticky navigation & mobile drawer
│   │   ├── Footer.js            # Footer links & copyright
│   │   ├── ServiceModal.js      # Informational ritual modal (with App Download CTA)
│   │   ├── DownloadModal.js     # Dedicated download hub with QR code
│   │   ├── PanditModal.js       # Priest onboarding information
│   │   └── Toast.js             # User interaction feedback alerts
│   ├── sections/
│   │   ├── Hero.js              # "Find the Right Pandit for Your Puja"
│   │   ├── About.js             # Spiritual mission & philosophy
│   │   ├── Services.js          # Vedic ceremony grid
│   │   ├── HowItWorks.js        # 3-step timeline (Explore -> Download -> Book in App)
│   │   ├── ForPandits.js        # Benefits & onboarding for Vedic priests
│   │   ├── WhyPujaSetu.js       # 6 core feature cards
│   │   ├── DownloadApp.js       # "Your Puja Journey Starts With PujaSetu"
│   │   ├── FAQ.js               # Interactive question accordion
│   │   └── Contact.js           # Contact placeholders & inquiry form
│   ├── data/
│   │   ├── config.js            # Configurable app store URLs and contact info
│   │   ├── servicesData.js      # Comprehensive puja ritual catalog
│   │   └── faqData.js           # FAQ questions and answers
│   ├── styles/
│   │   ├── variables.css        # Saffron/Gold/Maroon design tokens
│   │   ├── reset.css            # Base stylesheet reset
│   │   ├── components.css       # Buttons, cards, modals, form controls
│   │   └── main.css             # Section layouts, animations, and media queries
│   └── main.js                  # Application entry point and event orchestrator
├── index.html                   # SEO-optimized HTML5 with OpenGraph & Schema.org JSON-LD
├── vite.config.js               # Lightweight Vite configuration
├── package.json                 # Scripts and dependencies
└── README.md                    # Website documentation
```

---

## How to Run Locally

### 1. Navigate to the website folder
```bash
cd website
```

### 2. Install dependencies
```bash
npm install
```

### 3. Start the development server
```bash
npm run dev
```
The website will be available at `http://localhost:5173`.

### 4. Build for production (Static Hosting)
```bash
npm run build
```
The optimized static bundle will be generated in `website/dist/`. You can preview the production bundle with:
```bash
npm run preview
```

---

## Configuration

To update Play Store / App Store links or contact details when published, edit:
[`website/src/data/config.js`](file:///d:/pujasetu1/website/src/data/config.js)
