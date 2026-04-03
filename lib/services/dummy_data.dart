import '../models/stay.dart';
import '../models/trip.dart';
import '../models/events_model.dart';
import '../models/shops_model.dart';

class DummyDataService {
  static List<Stay> getStays() {
    return [
      Stay(
        id: 'taj_palace',
        name: 'The Taj Mahal Palace',
        location: 'Colaba, South Mumbai',
        description:
            'Landmark luxury hotel by the Gateway of India with heritage rooms, sea views, and world-class dining.',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/1/1e/Taj_Mahal_Palace_Hotel_Mumbai.jpg',
        pricePerNight: 350.0,
        rating: 4.9,
        reviews: 2500,
        category: StayCategory.hotel,
      ),
      Stay(
        id: 'trident_np',
        name: 'Trident Nariman Point',
        location: 'Marine Drive, Mumbai',
        description:
            'Refined high-rise stay overlooking Marine Drive with pool, spa, and easy access to South Mumbai.',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/e/e0/Nariman_Point_Skyline.jpg',
        pricePerNight: 200.0,
        rating: 4.7,
        reviews: 1800,
        category: StayCategory.hotel,
      ),
      Stay(
        id: 'sahara_star',
        name: 'Sahara Star',
        location: 'Vile Parle (Airport), Mumbai',
        description:
            'Glass-domed airport hotel with tropical atrium, multiple restaurants, and a resort-style pool.',
        imageUrl:
            'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=85&w=1200',
        pricePerNight: 180.0,
        rating: 4.5,
        reviews: 1200,
        category: StayCategory.hotel,
      ),
    ];
  }

  static List<Event> getEvents() {
    return [
      Event(
        id: 'kgaf',
        name: 'Kala Ghoda Arts Festival',
        date: 'Jan 31 - Feb 8, 2026',
        location: 'Fort, South Mumbai',
        priceRange: 'Free Entry',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/e/e6/Kala_Ghoda_Arts_Festival_Mumbai.jpg',
        rating: 4.9,
      ),
      Event(
        id: 'mami',
        name: 'Mumbai Film Festival (MAMI)',
        date: 'Oct - Nov 2026',
        location: 'Juhu & Colaba',
        priceRange: '₹500 - ₹2000',
        imageUrl:
            'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&q=80&w=800',
        rating: 4.8,
      ),
    ];
  }

  static List<Shop> getShops() {
    return [
      Shop(
        id: 'aaram_vada_pav',
        name: 'Aaram Vada Pav',
        description:
            'Famous for Mumbai’s iconic vada pav, quick and budget-friendly snack spot.',
        location: 'Opp. CSMT Station',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/e/e9/Vada_Pav.jpg',
        category: ShopCategory.food,
      ),
      Shop(
        id: 'badshah_lassi',
        name: 'Badshah Cold Drinks',
        description:
            'Known for thick, creamy lassis and refreshing drinks in a bustling market area.',
        location: 'Crawford Market',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/0/05/Glass_of_Lassi.jpg',
        category: ShopCategory.food,
      ),
    ];
  }

  static List<Map<String, String>> getTrainRoutes() {
    return [
      {
        'line': 'Western Line',
        'route': 'Churchgate - Virar',
        'info':
            'Parallel to the west coast. Connects South Mumbai to northern suburbs.',
      },
      {
        'line': 'Central Line',
        'route': 'CSMT - Kalyan / Kasara',
        'info': 'Connects South Mumbai to central suburbs and beyond.',
      },
    ];
  }

  static List<Trip> getTrips() {
    return [
      Trip(
        id: 'mumbai_budget',
        title: 'Budget Mumbai Trip',
        location: 'Mumbai',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/5/5e/Marine_Drive_Mumbai.jpg',
        price: 1200.0,
        durationDays: 2,
        description:
            'Explore Mumbai\'s iconic landmarks and street food on a budget-friendly adventure.',
        highlights: ['Marine Drive', 'Gateway of India', 'Street Food Tour'],
        itinerary: {
          1: ItineraryDay(
            title: 'City Introduction',
            activities: 'Gateway of India, Colaba Causeway, Marine Drive walk.',
            stay: 'Budget Hotel in Colaba',
            travelInfo: 'Walk/Local Bus',
          ),
          2: ItineraryDay(
            title: 'Culture & Food',
            activities:
                'CSMVS Museum, Chowpatty Beach, Street food at Mohammed Ali Road.',
            stay: 'Budget Hotel in Colaba',
            travelInfo: 'Local Train',
          ),
        },
      ),
      Trip(
        id: 'mumbai_mid_budget',
        title: 'Mid Budget Mumbai Trip',
        location: 'Mumbai',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/1/1e/Taj_Mahal_Palace_Hotel_Mumbai.jpg',
        price: 3500.0,
        durationDays: 3,
        description:
            'Experience Mumbai\'s blend of history, culture, and modern attractions.',
        highlights: [
          'Elephanta Caves',
          'Bandra Reclamation',
          'Shopping & Dining',
        ],
        itinerary: {
          1: ItineraryDay(
            title: 'Heritage & History',
            activities:
                'Elephanta Caves boat ride, Gateway of India, Colaba exploration.',
            stay: 'Mid-range Hotel in Bandra',
            travelInfo: 'Boat/Local Train',
          ),
          2: ItineraryDay(
            title: 'Modern Mumbai',
            activities:
                'Bandra Bandstand, Linking Road shopping, Bandra Reclamation dining.',
            stay: 'Mid-range Hotel in Bandra',
            travelInfo: 'Taxi/Auto',
          ),
          3: ItineraryDay(
            title: 'Culture & Relaxation',
            activities:
                'Jehangir Art Gallery, Hanging Gardens, Marine Drive sunset.',
            stay: 'Mid-range Hotel in Bandra',
            travelInfo: 'Walk/Bus',
          ),
        },
      ),
      Trip(
        id: 'mumbai_premium',
        title: 'Premium Mumbai Experience',
        location: 'Mumbai',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/9/9e/Chhatrapati_Shivaji_Maharaj_Vastu_Sangrahalaya.jpg',
        price: 8500.0,
        durationDays: 4,
        description:
            'Luxurious Mumbai itinerary with fine dining, premium stays, and exclusive experiences.',
        highlights: [
          'Taj Hotel Stay',
          'Private Yacht Tour',
          'Museum Visits',
          'Fine Dining',
        ],
        itinerary: {
          1: ItineraryDay(
            title: 'Luxury Arrival',
            activities:
                'Private transfer, Taj Mahal Palace check-in, Gateway of India private tour.',
            stay: 'Taj Mahal Palace',
            travelInfo: 'Private Car',
          ),
          2: ItineraryDay(
            title: 'Heritage & Culture',
            activities:
                'CSMVS Museum private tour, Jehangir Art Gallery, Colaba fine dining.',
            stay: 'Taj Mahal Palace',
            travelInfo: 'Private Car',
          ),
          3: ItineraryDay(
            title: 'Adventure & Relaxation',
            activities:
                'Elephanta Caves private boat, Marine Drive sunset cruise, Bandra nightlife.',
            stay: 'Taj Mahal Palace',
            travelInfo: 'Private Yacht',
          ),
          4: ItineraryDay(
            title: 'Farewell Mumbai',
            activities:
                'Hanging Gardens, Siddhivinayak Temple, departure transfer.',
            stay: 'Taj Mahal Palace',
            travelInfo: 'Private Car',
          ),
        },
      ),
      Trip(
        id: 'mumbai_family',
        title: 'Family Mumbai Adventure',
        location: 'Mumbai',
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/commons/8/8e/Juhu_Beach_Mumbai.jpg',
        price: 2800.0,
        durationDays: 3,
        description:
            'Perfect family trip with kid-friendly activities, beaches, and cultural experiences.',
        highlights: [
          'Juhu Beach',
          'Water Kingdom',
          'Family Dining',
          'Cultural Sites',
        ],
        itinerary: {
          1: ItineraryDay(
            title: 'Beach Day',
            activities:
                'Juhu Beach picnic, Marine Drive walk, Chowpatty ice cream.',
            stay: 'Family Hotel in Juhu',
            travelInfo: 'Taxi',
          ),
          2: ItineraryDay(
            title: 'Fun & Adventure',
            activities:
                'Water Kingdom or Snow City, Bandra Bandstand, family dining.',
            stay: 'Family Hotel in Juhu',
            travelInfo: 'Taxi',
          ),
          3: ItineraryDay(
            title: 'Culture & Temples',
            activities:
                'Siddhivinayak Temple, Hanging Gardens, local market shopping.',
            stay: 'Family Hotel in Juhu',
            travelInfo: 'Walk/Bus',
          ),
        },
      ),
      Trip(
        id: 'mumbai_romantic',
        title: 'Romantic Mumbai Getaway',
        location: 'Mumbai',
        imageUrl:
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&q=80&w=800',
        price: 4200.0,
        durationDays: 3,
        description:
            'Romantic escape with sunset views, fine dining, and intimate experiences.',
        highlights: [
          'Sunset Cruises',
          'Romantic Dining',
          'Private Tours',
          'Beach Walks',
        ],
        itinerary: {
          1: ItineraryDay(
            title: 'Romantic Start',
            activities:
                'Marine Drive sunset walk, intimate dinner at Colaba, Gateway illumination.',
            stay: 'Boutique Hotel in Colaba',
            travelInfo: 'Walk/Taxi',
          ),
          2: ItineraryDay(
            title: 'Couples Paradise',
            activities:
                'Bandra Bandstand picnic, private yacht tour, fine dining experience.',
            stay: 'Boutique Hotel in Colaba',
            travelInfo: 'Private Transfer',
          ),
          3: ItineraryDay(
            title: 'Memorable Farewell',
            activities:
                'Hanging Gardens visit, romantic breakfast, departure with memories.',
            stay: 'Boutique Hotel in Colaba',
            travelInfo: 'Private Car',
          ),
        },
      ),
    ];
  }
}
