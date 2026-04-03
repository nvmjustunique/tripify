import '../models/trip.dart';

class AiService {
  /// Mumbai budget optimization helper (legacy usage)
  static Map<String, dynamic> optimizeBudget(double budget, Trip selectedTrip) {
    final inrBudget = budget * 80;
    if (inrBudget < selectedTrip.price * 80) {
      return {
        'originalPrice': selectedTrip.price * 80,
        'newPrice': inrBudget,
        'adjustments': [
          'Switch from Taj Mahal Palace to a Heritage Boutique Homestay in Colaba',
          'Use Mumbai Local trains instead of private cabs (saves ~₹500/day)',
          'Enjoy Vada Pav & Chowpatty street food instead of fine dining',
          'Explore free attractions: Marine Drive, Gateway of India, Haji Ali',
        ],
        'itineraryChanges': 'Days focused on heritage walks and local transit.',
      };
    } else {
      return {
        'originalPrice': selectedTrip.price * 80,
        'newPrice': selectedTrip.price * 80,
        'adjustments': [
          'Your budget is perfect for this premium Mumbai experience! 🎉'
        ],
        'itineraryChanges': 'No changes needed.',
      };
    }
  }

  /// Generates a real, budget-aware Mumbai itinerary.
  /// Budget is in INR.
  static List<ItineraryDay> generatePersonalizedItinerary(
      double budgetInr, int daysCount) {
    final double dailyBudget = budgetInr / daysCount;
    final List<ItineraryDay> days = [];

    if (dailyBudget < 500) {
      // Ultra-low budget (< ₹500/day)
      for (int i = 1; i <= daysCount; i++) {
        days.add(_ultraLowDay(i));
      }
    } else if (dailyBudget < 1500) {
      // Low budget (₹500–₹1500/day)
      for (int i = 1; i <= daysCount; i++) {
        days.add(_lowBudgetDay(i));
      }
    } else if (dailyBudget < 4000) {
      // Mid budget (₹1500–₹4000/day)
      for (int i = 1; i <= daysCount; i++) {
        days.add(_midBudgetDay(i));
      }
    } else {
      // High budget (₹4000+/day)
      for (int i = 1; i <= daysCount; i++) {
        days.add(_highBudgetDay(i));
      }
    }

    return days;
  }

  static ItineraryDay _ultraLowDay(int dayNum) {
    final options = [
      ItineraryDay(
        title: '🚶 Heritage Walk — Free Day',
        activities:
            'CST Heritage Walk (free) → Crawford Market browsing → Aaram Vada Pav lunch (₹20) → Marine Drive sunset (free) → Girgaon Chowpatty bhelpuri (₹50).',
        stay: 'Budget Hostel — Zostel Mumbai or backpacker lodge (₹400–₹600/night)',
        travelInfo: 'Walk + BEST Bus (₹5–₹15/ride). Total transport ~₹30.',
      ),
      ItineraryDay(
        title: '🕌 Spiritual & Scenic',
        activities:
            'Haji Ali Dargah (free) → Worli Sea Face walk → Siddhivinayak Temple darshan → Dadar flower market → Chowpatty beach.',
        stay: 'Zostel Mumbai or Government Tourist Hostel',
        travelInfo: 'Local train Western Line + walk. Total ~₹30.',
      ),
      ItineraryDay(
        title: '🌳 Nature & Culture',
        activities:
            'Hanging Gardens (free) → Kamala Nehru Park → Banganga Tank → Malabar Hill Forest Walk → Juhu Beach sunset.',
        stay: 'Budget Hostel near Juhu',
        travelInfo: 'Bus + auto-rickshaw. Total ~₹60.',
      ),
    ];
    return options[(dayNum - 1) % options.length];
  }

  static ItineraryDay _lowBudgetDay(int dayNum) {
    final options = [
      ItineraryDay(
        title: '🏛️ South Mumbai Explorer',
        activities:
            'Gateway of India → Colaba Causeway window shopping → Leopold Café (₹300) → CST station → Marine Drive sunset → Chowpatty dinner (₹150).',
        stay: 'Budget Hotel in Fort or Colaba (₹800–₹1200/night)',
        travelInfo: 'Walk + Ferry to Gateway (₹150 return). Total ~₹450.',
      ),
      ItineraryDay(
        title: '🎨 Art & Craft Quarter',
        activities:
            'Jehangir Art Gallery (free) → CSMVS Museum (₹85) → Khotachi Wadi heritage walk → Chor Bazaar browsing → Dinner Khao Galli Dadar.',
        stay: 'Budget Hotel in Fort area',
        travelInfo: 'Local train + walk. Total ~₹100.',
      ),
      ItineraryDay(
        title: '🏖️ Suburban Beach Day',
        activities:
            'Juhu Beach morning walk → ISKCON Temple (₹0) → Bandra Bandstand → Linking Road browsing → Elco Pani Puri at Bandra.',
        stay: 'Airbnb or Budget Hotel in Bandra (~₹1200–₹1500)',
        travelInfo: 'Western Line train + rickshaw. Total ~₹120.',
      ),
    ];
    return options[(dayNum - 1) % options.length];
  }

  static ItineraryDay _midBudgetDay(int dayNum) {
    final options = [
      ItineraryDay(
        title: '⛵ Elephanta Caves Adventure',
        activities:
            'Ferry from Gateway to Elephanta (₹220 return) → Caves tour guide (₹500) → Colaba Social café lunch (₹600) → Sassoon Dock visit → Marine Drive evening stroll.',
        stay: 'Boutique Hotel or Airbnb Bandra/Colaba (₹2500–₹3500/night)',
        travelInfo: 'Taxi (₹400–₹600/day). Comfortable & hassle-free.',
      ),
      ItineraryDay(
        title: '☕ Bandra Café Culture',
        activities:
            'Breakfast at Elco Pani Puri → Wordcraft Books browsing → Prithvi Theatre (show ₹300) → Café hopping: Perch, Smoke House Deli → Linking Road shopping.',
        stay: 'Boutique Stay in Bandra West',
        travelInfo: 'Uber + rickshaw. Total ~₹500.',
      ),
      ItineraryDay(
        title: '🏛️ Museum & Culture Day',
        activities:
            'CSMVS Museum (₹250 guided tour) → Dr. Bhau Daji Lad Museum (₹100) → Lunch at Swati Snacks (₹500) → Worli Sea Link drive at dusk.',
        stay: 'Heritage Boutique Hotel Fort/Colaba',
        travelInfo: 'Taxi + walk. Total ~₹600.',
      ),
    ];
    return options[(dayNum - 1) % options.length];
  }

  static ItineraryDay _highBudgetDay(int dayNum) {
    final options = [
      ItineraryDay(
        title: '👑 Royal South Mumbai',
        activities:
            'High Tea at Taj Sea Lounge (₹2500) → Private heritage walk with expert guide (₹3000) → Sea Link drive at dusk → Dinner at Wasabi at Taj Hotel (₹5000+).',
        stay: 'The Taj Mahal Palace, Colaba (₹25,000–₹45,000/night)',
        travelInfo: 'Chauffeur-driven car arranged by hotel.',
      ),
      ItineraryDay(
        title: '🛥️ Private Yacht & Fine Dining',
        activities:
            'Private yacht from Mumbai Harbour (₹15,000) → Gateway of India & Elephanta views from the sea → Cocktails at Aer Rooftop Bar → Fine dining at Yauatcha (₹4000/person).',
        stay: 'The Taj Mahal Palace or JW Marriott Juhu',
        travelInfo: 'Luxury sedan with driver. Premium comfort throughout.',
      ),
      ItineraryDay(
        title: '🚁 Helicopter Tour + Spa Day',
        activities:
            'Helicopter city overview tour (₹12,000/person) → Spa at JWellness Marriott (₹6000) → Shopping at Palladium Mall → Rooftop dinner at Asilo (₹5000/person).',
        stay: 'JW Marriott Mumbai Juhu (₹20,000+/night)',
        travelInfo: 'Hotel concierge handles all transfers.',
      ),
    ];
    return options[(dayNum - 1) % options.length];
  }
}
