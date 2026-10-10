import '../models/puja_samagri.dart';

class PujaSamagriService {
  /// Map of service names to lists of recommended Samagri items
  static final Map<String, List<SamagriItem>> _samagriDatabase = {
    'Satyanarayan Katha': [
      SamagriItem(id: 'sk1', name: 'Turmeric Powder (Haldi)', quantity: '100g', category: 'Grains & Spices'),
      SamagriItem(id: 'sk2', name: 'Kumkum / Roli', quantity: '50g', category: 'Grains & Spices'),
      SamagriItem(id: 'sk3', name: 'Chandan Paste', quantity: '1 Box', category: 'Pooja Essentials'),
      SamagriItem(id: 'sk4', name: 'Mango Leaves (Aam ke Patte)', quantity: '11 Leaves', category: 'Flowers & Leaves'),
      SamagriItem(id: 'sk5', name: 'Coconut with Coir (Nariyal)', quantity: '2 Pcs', category: 'Pooja Essentials'),
      SamagriItem(id: 'sk6', name: 'Panchamrut (Milk, Curd, Ghee, Honey, Sugar)', quantity: '1 Bowl', category: 'Sacred Liquids'),
      SamagriItem(id: 'sk7', name: 'Wheat Flour / Suji (for Sheera Prasad)', quantity: '500g', category: 'Prasad Items'),
      SamagriItem(id: 'sk8', name: 'Fresh Fruits (Banana, Apple, etc.)', quantity: '5 Types', category: 'Prasad Items'),
      SamagriItem(id: 'sk9', name: 'Tulsi Leaves (Tulsi Dal)', quantity: '21 Leaves', category: 'Flowers & Leaves'),
      SamagriItem(id: 'sk10', name: 'Red Cloth (Altar Cloth)', quantity: '1 Meter', category: 'Pooja Essentials'),
      SamagriItem(id: 'sk11', name: 'Betel Leaves & Betel Nuts (Paan-Supari)', quantity: '11 Pairs', category: 'Pooja Essentials'),
      SamagriItem(id: 'sk12', name: 'Camphor (Kapur) & Incense Sticks', quantity: '1 Pack', category: 'Pooja Essentials'),
    ],
    'Griha Pravesh': [
      SamagriItem(id: 'gp1', name: 'Copper Kalash', quantity: '1 Pc', category: 'Vessels & Items'),
      SamagriItem(id: 'gp2', name: 'Coconut with Coir', quantity: '2 Pcs', category: 'Pooja Essentials'),
      SamagriItem(id: 'gp3', name: 'Mango Leaves', quantity: '11 Leaves', category: 'Flowers & Leaves'),
      SamagriItem(id: 'gp4', name: 'Raw Rice (Akshat)', quantity: '1 kg', category: 'Grains & Spices'),
      SamagriItem(id: 'gp5', name: 'Fresh Cow Milk (for boiling ritual)', quantity: '1 Litre', category: 'Sacred Liquids'),
      SamagriItem(id: 'gp6', name: 'Navgraha Samagri & Havan Wood', quantity: '1 Packet', category: 'Havan Items'),
      SamagriItem(id: 'gp7', name: 'Desi Cow Ghee', quantity: '500g', category: 'Sacred Liquids'),
      SamagriItem(id: 'gp8', name: 'Red & Yellow Cloth Piece', quantity: '2 Meters', category: 'Pooja Essentials'),
      SamagriItem(id: 'gp9', name: 'Door Toran (Marigold Garland)', quantity: '1 Pc', category: 'Flowers & Leaves'),
      SamagriItem(id: 'gp10', name: 'Sweets (Laddoo/Peda)', quantity: '1 kg', category: 'Prasad Items'),
    ],
    'Havan / Yagna': [
      SamagriItem(id: 'h1', name: 'Havan Kund & Wood (Samidha)', quantity: '5 kg', category: 'Havan Items'),
      SamagriItem(id: 'h2', name: 'Pure Desi Cow Ghee', quantity: '1 kg', category: 'Sacred Liquids'),
      SamagriItem(id: 'h3', name: 'Special Havan Samagri Mix', quantity: '1 kg', category: 'Havan Items'),
      SamagriItem(id: 'h4', name: 'Camphor (Bhimseni Kapur)', quantity: '100g', category: 'Havan Items'),
      SamagriItem(id: 'h5', name: 'Guggal & Loban Resin', quantity: '250g', category: 'Havan Items'),
      SamagriItem(id: 'h6', name: 'Dry Fruits & Sesame Seeds (Til)', quantity: '250g', category: 'Havan Items'),
      SamagriItem(id: 'h7', name: 'Dry Coconut (Gola for Purnahuti)', quantity: '1 Pc', category: 'Havan Items'),
    ],
    'Ganesha Puja': [
      SamagriItem(id: 'g1', name: 'Durva Grass (21 Strands)', quantity: '1 Bunch', category: 'Flowers & Leaves'),
      SamagriItem(id: 'g2', name: 'Red Hibiscus / Marigold Flowers', quantity: '11 Flowers', category: 'Flowers & Leaves'),
      SamagriItem(id: 'g3', name: 'Fresh Modaks or Besan Laddoos', quantity: '11 Pcs', category: 'Prasad Items'),
      SamagriItem(id: 'g4', name: 'Janeyu (Sacred Thread)', quantity: '2 Pairs', category: 'Pooja Essentials'),
      SamagriItem(id: 'g5', name: 'Sindoor (Orange Powder)', quantity: '50g', category: 'Grains & Spices'),
      SamagriItem(id: 'g6', name: 'Paan-Supari & Coconut', quantity: '5 Pairs', category: 'Pooja Essentials'),
    ],
    'Rudrabhishek': [
      SamagriItem(id: 'r1', name: 'Fresh Belpatra (Bilva Leaves)', quantity: '108 Leaves', category: 'Flowers & Leaves'),
      SamagriItem(id: 'r2', name: 'Fresh Cow Milk & Curd', quantity: '1 Litre Each', category: 'Sacred Liquids'),
      SamagriItem(id: 'r3', name: 'Honey, Pure Ghee & Sugar', quantity: '200g Each', category: 'Sacred Liquids'),
      SamagriItem(id: 'r4', name: 'Ganga Jal & Rose Water', quantity: '1 Bottle', category: 'Sacred Liquids'),
      SamagriItem(id: 'r5', name: 'Bhasma (Vibhuti) & Chandan', quantity: '1 Pack', category: 'Pooja Essentials'),
      SamagriItem(id: 'r6', name: 'Dhatura Flower & Fruit', quantity: '1 Set', category: 'Flowers & Leaves'),
      SamagriItem(id: 'r7', name: 'Sugarcane Juice (Ikshu Ras)', quantity: '500ml', category: 'Sacred Liquids'),
    ],
    'Navchandi Yagna': [
      SamagriItem(id: 'ny1', name: 'Red Chunri & Saree for Goddess', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'ny2', name: 'Navchandi Special Havan Samagri', quantity: '2 kg', category: 'Havan Items'),
      SamagriItem(id: 'ny3', name: 'Pure Desi Cow Ghee', quantity: '1.5 kg', category: 'Sacred Liquids'),
      SamagriItem(id: 'ny4', name: 'Samidha Wood & Dry Coconut (Gola)', quantity: '5 kg + 2 Pcs', category: 'Havan Items'),
      SamagriItem(id: 'ny5', name: 'Kumkum, Haldi, Sindoor & Chandan', quantity: '100g Each', category: 'Grains & Spices'),
      SamagriItem(id: 'ny6', name: 'Red Flowers & Lotus (Kamal Phool)', quantity: '21 Flowers', category: 'Flowers & Leaves'),
      SamagriItem(id: 'ny7', name: 'Panchamrut & Pomegranate Seeds', quantity: '1 Bowl', category: 'Sacred Liquids'),
    ],
    'Grah Shanti': [
      SamagriItem(id: 'gs1', name: 'Navgraha Samagri Packet & Wood', quantity: '1 Packet', category: 'Havan Items'),
      SamagriItem(id: 'gs2', name: 'Nine Color Cloth Pieces (Navrang)', quantity: '9 Pieces', category: 'Pooja Essentials'),
      SamagriItem(id: 'gs3', name: 'Navdhanya (9 Grains Set)', quantity: '250g Each', category: 'Grains & Spices'),
      SamagriItem(id: 'gs4', name: 'Black Sesame Seeds & Mustard Seeds', quantity: '250g', category: 'Grains & Spices'),
      SamagriItem(id: 'gs5', name: 'Desi Ghee & Havan Kund', quantity: '1 kg', category: 'Sacred Liquids'),
      SamagriItem(id: 'gs6', name: 'Copper Kalash & Coconut', quantity: '1 Set', category: 'Vessels & Items'),
    ],
    'Narayanbali': [
      SamagriItem(id: 'nb1', name: 'Black Sesame Seeds (Til)', quantity: '500g', category: 'Grains & Spices'),
      SamagriItem(id: 'nb2', name: 'Darbha Grass (Kusha Grass)', quantity: '1 Bundle', category: 'Flowers & Leaves'),
      SamagriItem(id: 'nb3', name: 'Copper Kalash & White Cloth Piece', quantity: '2 Sets', category: 'Vessels & Items'),
      SamagriItem(id: 'nb4', name: 'Fresh Cow Milk, Honey & Ghee', quantity: '500ml Each', category: 'Sacred Liquids'),
      SamagriItem(id: 'nb5', name: 'Rice Flour & Barley (Jau) for Pind', quantity: '1 kg', category: 'Grains & Spices'),
      SamagriItem(id: 'nb6', name: 'Camphor, Chandan & Incense', quantity: '1 Packet', category: 'Pooja Essentials'),
    ],
    'Panchbali': [
      SamagriItem(id: 'pb1', name: 'Five Offering Bowls / Leaves', quantity: '5 Sets', category: 'Pooja Essentials'),
      SamagriItem(id: 'pb2', name: 'Rice Flour, Cooked Rice & Ghee', quantity: '500g', category: 'Prasad Items'),
      SamagriItem(id: 'pb3', name: 'Tulsi Leaves & Durva Grass', quantity: '1 Bunch Each', category: 'Flowers & Leaves'),
      SamagriItem(id: 'pb4', name: 'Paan-Supari & Curd', quantity: '5 Pairs', category: 'Pooja Essentials'),
      SamagriItem(id: 'pb5', name: 'Ganga Jal & Rose Water', quantity: '1 Bottle', category: 'Sacred Liquids'),
    ],
    'Kaal Sarp Dosh Nivaran': [
      SamagriItem(id: 'ks1', name: 'Silver Snake Pair (Nag-Nagin)', quantity: '1 Pair', category: 'Pooja Essentials'),
      SamagriItem(id: 'ks2', name: 'Black Sesame Seeds & Black Urad', quantity: '500g', category: 'Grains & Spices'),
      SamagriItem(id: 'ks3', name: 'Fresh Belpatra & Milk', quantity: '21 Leaves + 1L', category: 'Sacred Liquids'),
      SamagriItem(id: 'ks4', name: 'Blue/Black Cloth Piece', quantity: '1 Meter', category: 'Pooja Essentials'),
      SamagriItem(id: 'ks5', name: 'Navgraha Havan Samagri & Wood', quantity: '1 Packet', category: 'Havan Items'),
    ],
    'Mahamrityunjaya Jaap': [
      SamagriItem(id: 'mj1', name: 'Rudraksha Rosary Mala (108 Beads)', quantity: '1 Mala', category: 'Pooja Essentials'),
      SamagriItem(id: 'mj2', name: 'Fresh Belpatra & Milk Abhishekam', quantity: '108 Leaves', category: 'Flowers & Leaves'),
      SamagriItem(id: 'mj3', name: 'Pure Desi Ghee & Mustard Oil Lamp', quantity: '500g', category: 'Sacred Liquids'),
      SamagriItem(id: 'mj4', name: 'Bhimseni Kapur & Guggal Resin', quantity: '100g', category: 'Havan Items'),
      SamagriItem(id: 'mj5', name: 'White Sweet (Kheer/Peda)', quantity: '500g', category: 'Prasad Items'),
    ],
    'Laxmi Kuber Puja': [
      SamagriItem(id: 'lk1', name: 'Kuber Yantra & Silver Coin', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'lk2', name: 'Lotus Flowers & Red Roses', quantity: '11 Flowers', category: 'Flowers & Leaves'),
      SamagriItem(id: 'lk3', name: 'Whole Coriander Seeds (Dhana) & Jaggery', quantity: '250g', category: 'Grains & Spices'),
      SamagriItem(id: 'lk4', name: 'Kesar (Saffron) & Chandan Paste', quantity: '1 Box', category: 'Pooja Essentials'),
      SamagriItem(id: 'lk5', name: 'Rich Sweets (Kaju Katli/Peda)', quantity: '500g', category: 'Prasad Items'),
    ],
    'Randal Ma Puja': [
      SamagriItem(id: 'rm1', name: 'Randal Ma Loto & Copper Kalash', quantity: '2 Sets', category: 'Vessels & Items'),
      SamagriItem(id: 'rm2', name: 'Red Chunri & Saree Piece', quantity: '2 Sets', category: 'Pooja Essentials'),
      SamagriItem(id: 'rm3', name: 'Wheat Grains & Raw Rice', quantity: '2 kg', category: 'Grains & Spices'),
      SamagriItem(id: 'rm4', name: 'Pure Desi Cow Ghee for Akhand Diya', quantity: '1 kg', category: 'Sacred Liquids'),
      SamagriItem(id: 'rm5', name: 'Kansa Bowl & Coconut', quantity: '2 Sets', category: 'Pooja Essentials'),
      SamagriItem(id: 'rm6', name: 'Laddoo / Kansar Prasad', quantity: '1 kg', category: 'Prasad Items'),
    ],
    'Shraddha Kary': [
      SamagriItem(id: 'sh1', name: 'Barley (Jau) & Black Sesame (Til)', quantity: '500g Each', category: 'Grains & Spices'),
      SamagriItem(id: 'sh2', name: 'Kusha Grass (Darbha)', quantity: '1 Bundle', category: 'Flowers & Leaves'),
      SamagriItem(id: 'sh3', name: 'Rice Flour & Cooked Rice for Pind', quantity: '1 kg', category: 'Prasad Items'),
      SamagriItem(id: 'sh4', name: 'Fresh Cow Milk, Curd & Ghee', quantity: '500ml Each', category: 'Sacred Liquids'),
      SamagriItem(id: 'sh5', name: 'White Flowers & Tulsi Dal', quantity: '1 Bunch', category: 'Flowers & Leaves'),
      SamagriItem(id: 'sh6', name: 'White Cloth & Coin Tokens', quantity: '2 Sets', category: 'Pooja Essentials'),
    ],
    'Janoi Sanskar': [
      SamagriItem(id: 'jn1', name: 'Sacred Yajnopavita Thread (Janoi)', quantity: '11 Pairs', category: 'Pooja Essentials'),
      SamagriItem(id: 'jn2', name: 'Yellow & Red Dhoti Cloth', quantity: '2 Meters', category: 'Pooja Essentials'),
      SamagriItem(id: 'jn3', name: 'Palash Staff (Danda) & Munj Grass Belt', quantity: '1 Set', category: 'Vessels & Items'),
      SamagriItem(id: 'jn4', name: 'Pure Desi Ghee & Havan Samagri', quantity: '1 kg', category: 'Havan Items'),
      SamagriItem(id: 'jn5', name: 'Besan Laddoos for Bhiksha', quantity: '1 kg', category: 'Prasad Items'),
    ],
    'Mantra Jaap': [
      SamagriItem(id: 'mjp1', name: 'Sphatik / Rudraksha Rosary (108 Beads)', quantity: '1 Mala', category: 'Pooja Essentials'),
      SamagriItem(id: 'mjp2', name: 'Asana Mat (Woolen / Kusha)', quantity: '1 Pc', category: 'Pooja Essentials'),
      SamagriItem(id: 'mjp3', name: 'Pure Cow Ghee Lamp & Kapur', quantity: '250g', category: 'Sacred Liquids'),
      SamagriItem(id: 'mjp4', name: 'Chandan Paste & Red/White Flowers', quantity: '1 Set', category: 'Flowers & Leaves'),
    ],
    'Murti Pratishtha': [
      SamagriItem(id: 'mp1', name: 'Panchamrut & Honey Set', quantity: '1 Litre', category: 'Sacred Liquids'),
      SamagriItem(id: 'mp2', name: 'Nine Gems (Navratna Set) & Silver Coins', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'mp3', name: 'New Poshak (Clothes) for Deity', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'mp4', name: 'Saffron (Kesar) & Chandan Paste', quantity: '1 Box', category: 'Pooja Essentials'),
      SamagriItem(id: 'mp5', name: 'Fresh Garlands & Lotus Flowers', quantity: '5 Garlands', category: 'Flowers & Leaves'),
      SamagriItem(id: 'mp6', name: 'Havan Wood & Desi Ghee', quantity: '3 kg', category: 'Havan Items'),
    ],
    'Pitru Kary': [
      SamagriItem(id: 'pk1', name: 'Black Sesame Seeds & Kusha Grass', quantity: '500g', category: 'Grains & Spices'),
      SamagriItem(id: 'pk2', name: 'Copper Kalash & Water Vessels', quantity: '2 Pcs', category: 'Vessels & Items'),
      SamagriItem(id: 'pk3', name: 'Cooked Rice & Barley for Tarpana', quantity: '1 kg', category: 'Prasad Items'),
      SamagriItem(id: 'pk4', name: 'Fresh Cow Milk & Honey', quantity: '500ml', category: 'Sacred Liquids'),
      SamagriItem(id: 'pk5', name: 'White Towel & Betel Nuts', quantity: '1 Set', category: 'Pooja Essentials'),
    ],
    'Janmakshar Dosh': [
      SamagriItem(id: 'jd1', name: 'Navgraha Dosh Yantra & Copper Token', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'jd2', name: 'Black Urad, Mustard Oil & Sesame', quantity: '500g', category: 'Grains & Spices'),
      SamagriItem(id: 'jd3', name: 'Navgraha Wood & Desi Ghee', quantity: '1 Packet', category: 'Havan Items'),
      SamagriItem(id: 'jd4', name: 'Red/Black Cloth & Coin Tokens', quantity: '2 Sets', category: 'Pooja Essentials'),
    ],
    'Vastu Shanti': [
      SamagriItem(id: 'v1', name: 'Vastu Yantra & Copper Coins', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'v2', name: 'Mustard Seeds (Rai) & Sea Salt', quantity: '250g', category: 'Grains & Spices'),
      SamagriItem(id: 'v3', name: 'Coconut & Red Cloth', quantity: '1 Set', category: 'Pooja Essentials'),
      SamagriItem(id: 'v4', name: 'Navgraha Wood & Ghee', quantity: '1 Packet', category: 'Havan Items'),
      SamagriItem(id: 'v5', name: 'Five Metals (Panchdhatu)', quantity: '1 Token', category: 'Pooja Essentials'),
    ],
  };

  /// Get samagri list for a specific ritual service name. Fallback provided if service not found.
  static List<SamagriItem> getSamagriForService(String serviceName) {
    // Try exact match or partial match
    for (var key in _samagriDatabase.keys) {
      if (serviceName.toLowerCase().contains(key.toLowerCase()) ||
          key.toLowerCase().contains(serviceName.toLowerCase())) {
        return _samagriDatabase[key]!.map((item) => item.copyWith()).toList();
      }
    }

    // Default universal Puja Samagri list if specific ritual list is absent
    return [
      SamagriItem(id: 'def1', name: 'Kumkum & Haldi', quantity: '50g Each', category: 'Grains & Spices'),
      SamagriItem(id: 'def2', name: 'Chandan Paste', quantity: '1 Box', category: 'Pooja Essentials'),
      SamagriItem(id: 'def3', name: 'Coconut with Coir', quantity: '1 Pc', category: 'Pooja Essentials'),
      SamagriItem(id: 'def4', name: 'Incense Sticks (Agarbatti) & Kapur', quantity: '1 Pack', category: 'Pooja Essentials'),
      SamagriItem(id: 'def5', name: 'Fresh Flowers & Garlands', quantity: '1 Set', category: 'Flowers & Leaves'),
      SamagriItem(id: 'def6', name: 'Paan-Supari & Coin Tokens', quantity: '5 Pairs', category: 'Pooja Essentials'),
      SamagriItem(id: 'def7', name: 'Fresh Fruits & Sweets', quantity: 'As Desired', category: 'Prasad Items'),
    ];
  }
}
