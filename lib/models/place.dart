enum PlaceCategory { food, shopping, recreational, scenic, beaches, cultural }

class MumbaiPlace {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final PlaceCategory category;
  final String? priceRange;
  final String? entryFee;

  const MumbaiPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.category,
    this.priceRange,
    this.entryFee,
  });
}

final List<MumbaiPlace> allMumbaiPlaces = [
  // --- FOOD ---
  const MumbaiPlace(
    id: 'food_1',
    name: 'Shree Thaker Bhojanalay',
    location: 'Bhuleshwar',
    description:
        'A legendary Gujarati standard dining hall renowned for its unlimited, authentic thali.',
    imageUrl:
        'https://images.unsplash.com/photo-1626775238053-4315516eedc9?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.food,
    priceRange: '₹300-600',
  ),
  const MumbaiPlace(
    id: 'food_2',
    name: 'Rama Krishna Restaurant',
    location: 'Matunga',
    description:
        'Iconic South Indian delicacies including soft idlis and crispy dosas in a nostalgia-filled setup.',
    imageUrl:
        'https://images.unsplash.com/photo-1625220194771-7ebdea0b70b9?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.food,
    priceRange: '₹100-300',
  ),
  const MumbaiPlace(
    id: 'food_8',
    name: 'Aaram Vada Pav',
    location: 'Opposite CSMT Station',
    description:
        'Famous for Mumbai’s iconic vada pav, quick and budget-friendly snack spot.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/e/e9/Vada_Pav.jpg',
    category: PlaceCategory.food,
    priceRange: '₹20-50',
  ),
  const MumbaiPlace(
    id: 'food_9',
    name: 'Badshah Lassi',
    location: 'Crawford Market',
    description:
        'Known for thick, creamy lassis and refreshing drinks in a bustling market area.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/0/05/Glass_of_Lassi.jpg',
    category: PlaceCategory.food,
    priceRange: '₹100-200',
  ),
  const MumbaiPlace(
    id: 'food_10',
    name: 'Bademiya',
    location: 'Colaba',
    description:
        'Iconic late-night street side kebab eatery behind the Taj Hotel.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/6/6f/Mutton_Seekh_Kebab.jpg',
    category: PlaceCategory.food,
    priceRange: '₹300-600',
  ),

  // --- SHOPPING ---
  const MumbaiPlace(
    id: 'shop_1',
    name: 'Colaba Causeway',
    location: 'Colaba',
    description:
        'A vibrant street shopping strip offering vintage jewelry, trendy clothes, and antiques.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/3/3a/Colaba_Causeway_Mumbai.jpg',
    category: PlaceCategory.shopping,
  ),
  const MumbaiPlace(
    id: 'shop_4',
    name: 'Crawford Market',
    location: 'Fort',
    description:
        'Historic wholesale market for spices, fresh produce, and unique Victorian architecture.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/d/df/Crawford_Market_Mumbai.jpg',
    category: PlaceCategory.shopping,
  ),

  // --- RECREATIONAL / LANDMARKS ---
  const MumbaiPlace(
    id: 'rec_1',
    name: 'Sanjay Gandhi National Park',
    location: 'Borivali',
    description:
        'A massive protected forest within the city limits featuring the ancient Kanheri Caves.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/6/6e/Sanjay_Gandhi_National_Park.jpg',
    category: PlaceCategory.recreational,
  ),
  const MumbaiPlace(
    id: 'rec_2',
    name: 'Essel World',
    location: 'Gorai',
    description:
        'India\'s largest amusement park packed with thrilling rollercoasters and family rides.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/f/f2/EsselWorld_entrance.jpg',
    category: PlaceCategory.recreational,
  ),

  // --- SCENIC ---
  const MumbaiPlace(
    id: 'scen_1',
    name: 'Marine Drive',
    location: 'South Mumbai',
    description:
        'The iconic Queens Necklace promenade stretching across the Mumbai coastline.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/5/5e/Marine_Drive_Mumbai.jpg',
    category: PlaceCategory.scenic,
  ),
  const MumbaiPlace(
    id: 'scen_2',
    name: 'Gateway of India',
    location: 'Colaba',
    description:
        'The majestic arch monument built in the early 20th century overlooking the Arabian Sea.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/4/4d/Gateway_of_India.jpg',
    category: PlaceCategory.scenic,
  ),
  const MumbaiPlace(
    id: 'scen_3',
    name: 'The Taj Mahal Palace',
    location: 'Colaba',
    description:
        'India\'s most famous luxury hotel, an architectural marvel overlooking the Gateway of India.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/1/1e/Taj_Mahal_Palace_Hotel_Mumbai.jpg',
    category: PlaceCategory.scenic,
  ),
  const MumbaiPlace(
    id: 'scen_4',
    name: 'Haji Ali Dargah',
    location: 'Worli',
    description:
        'A beautiful floating mosque and tomb situated on an islet in the middle of the sea.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/1/18/Haji_Ali_Dargah%2C_Mumbai.jpg',
    category: PlaceCategory.scenic,
  ),
  const MumbaiPlace(
    id: 'exp_2',
    name: 'Night Marine Drive Walk',
    location: 'Marine Drive',
    description:
        'Scenic late-night walk along the Queen’s Necklace with sea breeze and skyline views.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/3/3a/Marine_Drive_at_Night_Mumbai.jpg',
    category: PlaceCategory.scenic,
  ),

  // --- BEACHES ---
  const MumbaiPlace(
    id: 'beach_1',
    name: 'Juhu Beach',
    location: 'Juhu',
    description:
        'Mumbai\'s most famous stretch of sand, perfect for long walks and street food binges.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/8/8e/Juhu_Beach_Mumbai.jpg',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_2',
    name: 'Versova Beach',
    location: 'Versova',
    description:
        'A pristine beach with clean sands and calm waters, ideal for picnics and sunset views.',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_3',
    name: 'Gorai Beach',
    location: 'Gorai',
    description:
        'Less crowded beach with beautiful mangroves and a peaceful atmosphere for relaxation.',
    imageUrl:
        'https://images.unsplash.com/photo-1505142468610-359e7d316be0?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_4',
    name: 'Madh Island Beach',
    location: 'Madh Island',
    description:
        'A hidden gem with untouched natural beauty, perfect for nature lovers and photography.',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_5',
    name: 'Manori Beach',
    location: 'Manori',
    description:
        'Tranquil beach with clear waters, ideal for swimming and enjoying local seafood.',
    imageUrl:
        'https://images.unsplash.com/photo-1505142468610-359e7d316be0?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_6',
    name: 'Marve Beach',
    location: 'Marve',
    description:
        'A local favorite with fresh fish stalls and a laid-back village atmosphere.',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_7',
    name: 'Uttan Beach',
    location: 'Uttan',
    description:
        'Secluded beach with golden sands and minimal crowds, perfect for a peaceful retreat.',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&q=80&w=800',
    category: PlaceCategory.beaches,
  ),
  const MumbaiPlace(
    id: 'beach_8',
    name: 'Dadar Chowpatty',
    location: 'Dadar',
    description:
        'Iconic beach with street food stalls, evening crowds, and the famous Chowpatty ice cream.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/3/3a/Chowpatty_Beach_Mumbai.jpg',
    category: PlaceCategory.beaches,
  ),

  // --- CULTURAL ---
  const MumbaiPlace(
    id: 'gem_1',
    name: 'Banganga Tank',
    location: 'Malabar Hill',
    description:
        'Ancient water tank surrounded by temples, offering a peaceful and historic vibe.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/9/90/Banganga_Tank_Mumbai.jpg',
    category: PlaceCategory.cultural,
  ),
  const MumbaiPlace(
    id: 'gem_2',
    name: 'Khotachiwadi',
    location: 'Girgaon',
    description:
        'Heritage village with colorful Portuguese-style houses and narrow lanes.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/6/6f/Khotachiwadi_Lane.jpg',
    category: PlaceCategory.cultural,
  ),
  const MumbaiPlace(
    id: 'art_1',
    name: 'Jehangir Art Gallery',
    location: 'Kala Ghoda',
    description:
        'Mumbai\'s premier institution for contemporary art since 1952.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/6/6f/Jehangir_Art_Gallery_Mumbai.jpg',
    category: PlaceCategory.cultural,
    entryFee: 'Free',
  ),
  const MumbaiPlace(
    id: 'mus_1',
    name: 'CSMVS Museum',
    location: 'Fort',
    description:
        'The premier art and history museum in Mumbai, formerly Prince of Wales Museum.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/9/9e/Chhatrapati_Shivaji_Maharaj_Vastu_Sangrahalaya.jpg',
    category: PlaceCategory.cultural,
    entryFee: '₹150',
  ),
  const MumbaiPlace(
    id: 'mus_5',
    name: 'Nehru Science Centre',
    location: 'Worli',
    description:
        'Largest science centre in India with over 500 hands-on science exhibits.',
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/3/3a/Nehru_Science_Centre_Mumbai.jpg',
    category: PlaceCategory.cultural,
    entryFee: '₹70',
  ),
];
