import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/stay.dart';
import '../models/trip.dart';
import '../models/booking.dart';
import '../models/user_profile.dart';
import '../models/events_model.dart';
import '../services/dummy_data.dart';

// Stays Provider
final staysProvider = StateProvider<List<Stay>>((ref) {
  return DummyDataService.getStays();
});

// Events Provider
final eventsProvider = StateNotifierProvider<EventsNotifier, List<Event>>((
  ref,
) {
  return EventsNotifier();
});

class EventsNotifier extends StateNotifier<List<Event>> {
  EventsNotifier() : super(DummyDataService.getEvents());

  void addEvent(Event event) {
    state = [...state, event];
  }
}

// Trips Provider
final tripsProvider = StateProvider<List<Trip>>((ref) {
  return DummyDataService.getTrips();
});

// Wishlist Provider (Wishlisted Stay IDs)
final wishlistProvider = StateNotifierProvider<WishlistNotifier, List<String>>((
  ref,
) {
  return WishlistNotifier();
});

class WishlistNotifier extends StateNotifier<List<String>> {
  WishlistNotifier() : super([]);

  void toggleWishlist(String id) {
    if (state.contains(id)) {
      state = state.where((item) => item != id).toList();
    } else {
      state = [...state, id];
    }
  }
}

// Bookings Provider
final bookingsProvider = StateNotifierProvider<BookingsNotifier, List<Booking>>(
  (ref) {
    return BookingsNotifier();
  },
);

class BookingsNotifier extends StateNotifier<List<Booking>> {
  BookingsNotifier() : super([]);

  void addBooking(Booking booking) {
    state = [...state, booking];
  }
}

// User Profile Provider
final userProfileProvider = StateProvider<UserProfile>((ref) {
  return UserProfile(
    name: 'Aditya Gupta',
    email: 'aditya@example.com',
    phoneNumber: '+1 234 567 890',
    profileImage:
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&w=400',
    rewardPoints: 1250,
  );
});

// Auth Provider
final isLoggedInProvider = StateProvider<bool>((ref) => false);
