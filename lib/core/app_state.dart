import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import '../data/mock_data.dart';
import '../data/models.dart';

typedef Booking = ({Venue venue, Court court, BookingDay day, TimeSlot slot});

/// In-memory state for the design build. Nothing is saved or sent anywhere.
class AppState extends ChangeNotifier {
  Locale locale = const Locale('ar');
  int tab = 0;

  // Profile. A null name or city falls back to the sample user.
  String? name;
  String? city;
  Uint8List? photo;
  Set<Sport> favourites = {Sport.football, Sport.padel};
  bool notificationsOn = true;

  // Booking being made.
  Venue venue = mockVenues.first;
  Court court = mockVenues.first.courts[1];
  BookingDay day = mockDays[1];
  TimeSlot slot = mockSlots[2];

  // The confirmed booking, shown as the next match.
  Booking booking = _sampleBooking;
  bool paid = false;

  List<ChatMessage> chat = [...mockChat];

  SearchFilters filters = const SearchFilters();

  void update(VoidCallback change) {
    change();
    notifyListeners();
  }

  void toggleLanguage() =>
      update(() => locale = Locale(locale.languageCode == 'ar' ? 'en' : 'ar'));

  void openTab(int index) => update(() => tab = index);

  void chooseVenue(Venue value) => update(() {
        venue = value;
        court = value.courts.first;
      });

  void confirmBooking() => update(() {
        booking = (venue: venue, court: court, day: day, slot: slot);
        paid = false;
      });

  void signOut() => update(() {
        tab = 0;
        name = null;
        city = null;
        photo = null;
        favourites = {Sport.football, Sport.padel};
        booking = _sampleBooking;
        paid = false;
        chat = [...mockChat];
        filters = const SearchFilters();
      });
}

final Booking _sampleBooking = (
  venue: mockVenues.first,
  court: mockVenues.first.courts[1],
  day: mockDays[1],
  slot: mockSlots[2],
);

final appState = AppState();
