// Sample data only. Replace this file with real data once the backend is ready.
import '../core/l10n.dart';
import 'models.dart';

const mockUserName = L('Omar Hassan', 'عمر حسن');
const mockUserFirstName = L('Omar', 'عمر');
const mockCity = L('Nasr City, Cairo', 'مدينة نصر، القاهرة');

const mockVenues = [
  Venue(
    name: L('Green Club', 'جرين كلوب'),
    area: L('Nasr City', 'مدينة نصر'),
    km: 1.2,
    rating: 4.7,
    reviews: 128,
    sports: [Sport.padel, Sport.tennis],
    tags: [L('Padel', 'بادل'), L('Tennis', 'تنس'), L('Parking', 'جراج')],
    freeTimes: ['8:00', '9:00'],
    courts: [
      Court(L('Padel court 1', 'ملعب بادل 1'), 260),
      Court(L('Padel court 2', 'ملعب بادل 2'), 260),
      Court(L('Tennis court', 'ملعب تنس'), 220),
    ],
    indoor: true,
    mapX: .70,
    mapY: .80,
  ),
  Venue(
    name: L('Nile Sports Hub', 'نايل سبورتس هب'),
    area: L('Heliopolis', 'مصر الجديدة'),
    km: 2.8,
    rating: 4.5,
    reviews: 94,
    sports: [Sport.football],
    tags: [L('Football', 'كرة قدم'), L('Parking', 'جراج')],
    freeTimes: ['8:00', '10:00'],
    courts: [
      Court(L('Football pitch 1', 'ملعب كرة 1'), 220),
      Court(L('Football pitch 2', 'ملعب كرة 2'), 240),
    ],
    mapX: .75,
    mapY: .405,
  ),
  Venue(
    name: L('Maadi Courts', 'ملاعب المعادي'),
    area: L('Maadi', 'المعادي'),
    km: 4.1,
    rating: 4.6,
    reviews: 76,
    sports: [Sport.padel],
    tags: [L('Padel', 'بادل')],
    freeTimes: ['9:00'],
    courts: [Court(L('Padel court 1', 'ملعب بادل 1'), 220)],
    mapX: .335,
    mapY: .57,
  ),
  Venue(
    name: L('Zamalek Arena', 'زمالك أرينا'),
    area: L('Zamalek', 'الزمالك'),
    km: 6.3,
    rating: 4.4,
    reviews: 51,
    sports: [Sport.tennis, Sport.squash],
    tags: [L('Tennis', 'تنس'), L('Squash', 'سكواش')],
    freeTimes: ['7:00', '8:00'],
    courts: [
      Court(L('Tennis court 1', 'ملعب تنس 1'), 220),
      Court(L('Squash court', 'ملعب سكواش'), 220),
    ],
    indoor: true,
    mapX: .268,
    mapY: .87,
  ),
];

const mockDays = [
  BookingDay(L('Wed', 'الأربعاء'), 4),
  BookingDay(L('Thu', 'الخميس'), 5),
  BookingDay(L('Fri', 'الجمعة'), 6),
  BookingDay(L('Sat', 'السبت'), 7),
  BookingDay(L('Sun', 'الأحد'), 8),
];

const mockSlots = [
  TimeSlot(6),
  TimeSlot(7),
  TimeSlot(8),
  TimeSlot(9),
  TimeSlot(10, booked: true),
  TimeSlot(11),
];

const mockPlayers = [
  Player(L('Ahmed Samir', 'أحمد سمير'), accepted: true),
  Player(L('Karim Adel', 'كريم عادل')),
  Player(L('Youssef Nabil', 'يوسف نبيل')),
];

const mockChat = [
  ChatMessage(L('Are we on for 8?', 'على ميعادنا الساعة 8؟')),
  ChatMessage(L('Yes, court 2 is booked', 'أيوه، ملعب 2 محجوز'), mine: true),
  ChatMessage(L('Great. I will bring balls', 'تمام. هجيب الكور معايا')),
  ChatMessage(L('Perfect', 'ممتاز'), mine: true),
];

const mockHistory = [
  PastMatch(L('Padel, Green Club', 'بادل، جرين كلوب'), L('Dec 1', '1 ديسمبر')),
  PastMatch(
      L('Football, Nile Hub', 'كرة قدم، نايل هب'), L('Nov 26', '26 نوفمبر')),
  PastMatch(L('Padel, Maadi Courts', 'بادل، ملاعب المعادي'),
      L('Nov 20', '20 نوفمبر')),
];
