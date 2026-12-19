import '../core/l10n.dart';

enum Sport {
  football(L('Football', 'كرة قدم')),
  padel(L('Padel', 'بادل')),
  tennis(L('Tennis', 'تنس')),
  squash(L('Squash', 'سكواش'));

  final L label;
  const Sport(this.label);
}

class Court {
  final L name;
  final int price;
  const Court(this.name, this.price);
}

class Venue {
  final L name;
  final L area;
  final double km;
  final double rating;
  final int reviews;
  final List<Sport> sports;
  final List<L> tags;
  final List<String> freeTimes;
  final List<Court> courts;
  final bool indoor;

  /// Pin position on the map picture, from 0 to 1.
  final double mapX, mapY;

  const Venue({
    required this.name,
    required this.area,
    required this.km,
    required this.rating,
    required this.reviews,
    required this.sports,
    required this.tags,
    required this.freeTimes,
    required this.courts,
    required this.mapX,
    required this.mapY,
    this.indoor = false,
  });

  int get priceFrom =>
      courts.map((c) => c.price).reduce((a, b) => a < b ? a : b);
}

class BookingDay {
  final L weekday;
  final int date;
  const BookingDay(this.weekday, this.date);

  L get label => L('${weekday.en} $date Dec', '${weekday.ar} $date ديسمبر');
}

class TimeSlot {
  final int hour; // 12-hour clock, always PM in the sample data
  final bool booked;
  const TimeSlot(this.hour, {this.booked = false});

  L get label => L('$hour:00 PM', '$hour:00 م');
  L get range => hour == 11
      ? const L('11:00 PM - 12:00 AM', '11:00 م - 12:00 ص')
      : L('$hour:00 PM - ${hour + 1}:00 PM', '$hour:00 - ${hour + 1}:00 م');
}

class Player {
  final L name;
  final bool accepted;
  const Player(this.name, {this.accepted = false});
}

class ChatMessage {
  final L text;
  final bool mine;
  const ChatMessage(this.text, {this.mine = false});
}

class PastMatch {
  final L title;
  final L date;
  const PastMatch(this.title, this.date);
}

enum MoreFilter {
  availableNow(L('Available now', 'متاح دلوقتي')),
  distance(L('Under 5 km', 'أقل من 5 كم')),
  rating(L('Rating 4.5+', 'تقييم 4.5+')),
  indoor(L('Indoor', 'ملعب مغطى'));

  final L label;
  const MoreFilter(this.label);
}

class SearchFilters {
  final Sport? sport;
  final double maxPrice;
  final Set<MoreFilter> more;
  final String query;

  const SearchFilters({
    this.sport,
    this.maxPrice = 300,
    this.more = const {},
    this.query = '',
  });

  /// Matching venues, nearest first.
  List<Venue> apply(List<Venue> venues) {
    final q = query.trim().toLowerCase();
    bool has(L text) =>
        text.en.toLowerCase().contains(q) || text.ar.contains(q);
    return venues.where((v) {
      if (sport != null && !v.sports.contains(sport)) return false;
      if (v.priceFrom > maxPrice) return false;
      if (more.contains(MoreFilter.availableNow) && v.freeTimes.isEmpty) {
        return false;
      }
      if (more.contains(MoreFilter.distance) && v.km >= 5) return false;
      if (more.contains(MoreFilter.rating) && v.rating < 4.5) return false;
      if (more.contains(MoreFilter.indoor) && !v.indoor) return false;
      return q.isEmpty ||
          has(v.name) ||
          has(v.area) ||
          v.sports.any((s) => has(s.label));
    }).toList()
      ..sort((a, b) => a.km.compareTo(b.km));
  }
}
