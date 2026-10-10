/**
 * PujaSetu Website Global Configuration
 * 
 * IMPORTANT:
 * App download URLs and contact endpoints are configured here.
 * Real Play Store / App Store URLs can be plugged in when available.
 */

export const APP_CONFIG = {
  appName: 'PujaSetu',
  tagline: 'Find the Right Pandit for Your Puja',
  description: 'PujaSetu is a sacred platform connecting Hindu devotees with qualified, experienced Vedic Pandits for religious ceremonies, rituals, and astrological consultations.',

  // App Download Links (Configurable Placeholders)
  downloads: {
    androidPlayStore: 'https://play.google.com/store/apps/details?id=com.pujasetu.app', // Placeholder URL
    androidDirectApk: '#download-app', // Placeholder
    iosAppStore: 'https://apps.apple.com/app/pujasetu/id000000000', // Placeholder
    isAndroidLive: false, // Flag to show "Coming Soon / In Review" or direct links
    isIosLive: false,
  },

  // Contact Details
  contact: {
    supportEmail: 'janidhoom61@gmail.com',
    inquiryEmail: 'janidhoom61@gmail.com',
    coordinationEmail: 'janidhoom61@gmail.com',
    phone: '+917861908681',
    workingHours: 'Mon – Sat: 10:00 AM – 7:00 PM IST',
    location: 'Ahmedabad, Gujrat, India',
  },

  // Social Channels
  social: {
    facebook: 'https://facebook.com/pujasetu',
    instagram: 'https://instagram.com/pujasetu',
    youtube: 'https://youtube.com/@pujasetu',
    twitter: 'https://twitter.com/pujasetu',
  },

  // Vedic Cultural Tenets
  principles: [
    { title: 'Vedic Authenticity', desc: 'Rituals performed strictly according to Shastric Vedic traditions.' },
    { title: 'Verified Backgrounds', desc: 'Pandits showcase their Gurukul lineage, Veda knowledge, and years of experience.' },
    { title: 'Transparent Dakshina', desc: 'Clear guidelines on Dakshina with complete respect for sacred traditions.' },
    { title: 'App-Exclusive Booking', desc: 'Safe, instant scheduling with real-time updates inside the mobile application.' }
  ]
};
