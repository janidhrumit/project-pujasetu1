/**
 * Puja Services Catalog
 * Note: These services are informational. Booking takes place inside the PujaSetu mobile app.
 */

export const PUJA_SERVICES = [
  {
    id: 'ganesh-puja',
    title: 'Ganesh Puja',
    sanskritName: 'श्री गणेश पूजन',
    category: 'Auspicious Beginnings',
    duration: '1.5 – 2 Hours',
    icon: '🕉️',
    shortDesc: 'Vighnaharta invocation for removing obstacles, welcoming prosperity, and blessing new ventures.',
    description: 'Lord Ganesha is revered as the remover of all hurdles and the harbinger of intellect and prosperity. Performed before embarking on any major journey, business inauguration, or auspicious ceremony.',
    auspiciousOccasions: ['New business opening', 'Before major rituals', 'Ganesh Chaturthi', 'Monthly Sankashti'],
    samagriHighlights: ['Durva Grass (21 strands)', 'Red Hibiscus / Marigold', 'Fresh Modaks / Laddoo', 'Janeyu thread', 'Sindoor & Akshat'],
    appNote: 'To check available Pandits, customize samagri, and schedule your Ganesh Puja, please download the PujaSetu mobile app.'
  },
  {
    id: 'satyanarayan-katha',
    title: 'Satyanarayan Puja & Katha',
    sanskritName: 'श्री सत्यनारायण कथा',
    category: 'Family Well-being',
    duration: '2.5 – 3 Hours',
    icon: '✨',
    shortDesc: 'Sacred recitation of Lord Vishnu’s glory bringing peace, harmony, and gratitude to the household.',
    description: 'A timeless Vedic ritual performed by families to express gratitude to Lord Satyanarayan (an incarnation of Lord Vishnu) for blessings received, milestones attained, or for peace and health.',
    auspiciousOccasions: ['Purnima (Full Moon)', 'Housewarming', 'Job promotion', 'Family milestones', 'Recovery from illness'],
    samagriHighlights: ['Sheera (Suji Prasad with Panchamrut)', 'Tulsi Leaves', 'Banana Stems & Mango Leaves', 'Paan-Supari & Coconut', 'Chandan & Roli'],
    appNote: 'To find experienced Purohits who recite the authentic Katha with Sanskrit verses and Hindi/regional explanations, use the PujaSetu app.'
  },
  {
    id: 'griha-pravesh',
    title: 'Griha Pravesh Puja',
    sanskritName: 'गृह प्रवेश एवं वास्तु शांति',
    category: 'New Home & Sanctification',
    duration: '3 – 4 Hours',
    icon: '🪔',
    shortDesc: 'Sanctifying your new home with Vastu Shanti, Navgraha Havan, and auspicious threshold rituals.',
    description: 'Moving into a new dwelling requires aligning celestial energies and seeking the blessings of Kshetrapal and Vastu Purusha. Griha Pravesh clears stagnant vibrations and fills the space with divine light.',
    auspiciousOccasions: ['Moving into a newly constructed house', 'Purchasing a resale home', 'Entering a renovated house on auspicious Muhurat'],
    samagriHighlights: ['Copper Kalash with Nariyal', 'Fresh Cow Milk for boiling over ritual', 'Toran of Mango leaves', 'Navgraha Havan samagri', 'Ghee & Samidha wood'],
    appNote: 'Discover certified Pandits specializing in Vastu calculation and complete Griha Pravesh rituals through the PujaSetu app.'
  },
  {
    id: 'wedding-puja',
    title: 'Wedding Puja (Vivah Sanskar)',
    sanskritName: 'वैदिक विवाह संस्कार',
    category: 'Sacred Sanskar',
    duration: '4 – 6 Hours / Multi-day',
    icon: '💍',
    shortDesc: 'Traditional Vedic matrimonial rites including Kanyadaan, Saptapadi, and Panigrahana.',
    description: 'The sacred union of two souls bonded by seven sacred vows in front of Agni Devata. Our Pandits uphold the sanctity of ancient Vedic marriage shlokas, creating an unforgettable and blessed ceremony.',
    auspiciousOccasions: ['Vedic Vivah', 'Sagan & Tilak', 'Haldi & Mehndi Puja', 'Ganesh Sthapana for weddings'],
    samagriHighlights: ['Havan Kund with Sacred Samidha', 'Mangalsutra & Sindoor', 'Laja (Puffed rice for Laja Homa)', 'Saptapadi Betel Nuts', 'Garlands & Sacred Threads'],
    appNote: 'Browse Pandits proficient in your regional wedding customs (North Indian, Gujarati, South Indian, Bengali) exclusively in the PujaSetu app.'
  },
  {
    id: 'navgraha-puja',
    title: 'Navgraha Puja & Shanti',
    sanskritName: 'नवग्रह शांति विधान',
    category: 'Astrological Harmony',
    duration: '2 – 3 Hours',
    icon: '☀️',
    shortDesc: 'Pacification of the nine planetary deities to alleviate doshas and restore planetary equilibrium.',
    description: 'Planetary alignments heavily influence worldly endeavors. The Navgraha Shanti ritual pleases Surya, Chandra, Mangala, Budha, Guru, Shukra, Shani, Rahu, and Ketu to minimize adverse astrological transits.',
    auspiciousOccasions: ['Graha Dosha resolution', 'Shani Sade Sati or Dhaiya', 'Birth chart transitions', 'Annual planetary harmony'],
    samagriHighlights: ['Navadhanya (Nine sacred grains)', 'Nine colored cloths', 'Navgraha Yantra', 'Ghee, Camphor & Havan samagri', 'Specific planetary flowers'],
    appNote: 'View experienced Vedic astrologers and ritual specialists for Navgraha Shanti on the PujaSetu mobile app.'
  },
  {
    id: 'rudrabhishek',
    title: 'Maha Rudrabhishek',
    sanskritName: 'महारुद्राभिषेक',
    category: 'Shiva Aradhana',
    duration: '2 – 2.5 Hours',
    icon: '🔱',
    shortDesc: 'Sacred ceremonial bathing of the Shiva Lingam with 11 Dravyas while chanting Sri Rudram.',
    description: 'One of the most potent Vedic ceremonies dedicated to Lord Shiva. Chanting the sacred Namakam and Chamakam brings profound mental peace, protection against negative forces, and inner purity.',
    auspiciousOccasions: ['Maha Shivratri', 'Mondays of Shravan month', 'Pradosham', 'Recovery from chronic health issues'],
    samagriHighlights: ['Fresh Bilva (Belpatra) leaves (108)', 'Panchamrut (Milk, Curd, Ghee, Honey, Sugar)', 'Ganga Jal & Rose Water', 'Sugarcane juice', 'Vibhuti & Sandalwood'],
    appNote: 'Schedule knowledgeable Purohits versed in Vedic Rudram recitation with full Samagri guidance inside the PujaSetu app.'
  },
  {
    id: 'havan-yagna',
    title: 'Havan & Sacred Yagna',
    sanskritName: 'वैदिक हवन एवं यज्ञ',
    category: 'Vedic Fire Rituals',
    duration: '2 – 3 Hours',
    icon: '🔥',
    shortDesc: 'Purifying the atmosphere and invoking deities through sacred Ahutis in consecrated Agni.',
    description: 'Yagna is the central pivot of Vedic culture. Offering sacred herbal formulations into consecrated fire purifies the prana of your home, burns karmic burdens, and invokes prosperity and health.',
    auspiciousOccasions: ['Birthdays & Anniversaries', 'New business setup', 'Seasonal transitions', 'Spiritual purification'],
    samagriHighlights: ['Dry Mango Wood (Samidha)', 'Pure Desi Cow Ghee', 'Special Havan Samagri (Guggal, Loban, Herbs)', 'Dry Fruits & Black Sesame (Til)', 'Purnahuti Dry Coconut'],
    appNote: 'The PujaSetu mobile app connects you with specialized Yagnik Pandits equipped with authentic Vedic procedures.'
  },
  {
    id: 'vastu-puja',
    title: 'Vastu Shanti Puja',
    sanskritName: 'वास्तु शांति पूजन',
    category: 'Spatial Harmony',
    duration: '2.5 – 3.5 Hours',
    icon: '🏛️',
    shortDesc: 'Harmonizing five elements (Panchamahabhuta) and rectifying architectural imbalances.',
    description: 'Vastu Shanti addresses spatial energy blocks in residential apartments, independent homes, or commercial premises. It brings balance between earth, water, fire, air, and space for peace of mind.',
    auspiciousOccasions: ['Pre-occupancy of buildings', 'Commercial office setups', 'Correction of structural Vastu faults', 'Before major renovations'],
    samagriHighlights: ['Vastu Purusha Yantra', 'Copper & Silver coins', 'Navratna & Panchadhatu elements', 'Sacred earth from holy rivers', 'Mustard seeds & Havan wood'],
    appNote: 'Use the PujaSetu app to discover Pandits certified in Vastu Shastra who analyze directions and perform the Shanti rite.'
  },
  {
    id: 'other-rituals',
    title: 'Festival & Custom Sanskars',
    sanskritName: 'अन्य वैदिक संस्कार व व्रत',
    category: 'Traditional Observances',
    duration: 'Varies by ritual',
    icon: '🌸',
    shortDesc: 'Namkaran, Mundan, Janeu, Shradh / Tarpan, Chandi Path, Lakshmi Puja, and customized rituals.',
    description: 'From the sixteen traditional Sanskars across life milestones to seasonal festivals like Diwali Lakshmi Puja, Navratri Chandi Path, and ancestral Pitru Paksha Tarpan, our platform covers every spiritual need.',
    auspiciousOccasions: ['Child birth & naming (Namkaran)', 'First hair cutting (Mundan)', 'Sacred thread ceremony (Upanayana)', 'Annual Pitru Shradh'],
    samagriHighlights: ['Ritual-specific samagri lists provided via app', 'Vedic scriptures and Stotras', 'Prasad essentials'],
    appNote: 'Download the PujaSetu mobile app to explore the full catalog of over 50+ specialized Vedic rites.'
  }
];
