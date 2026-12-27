import 'package:salon_book/domain/models/models.dart';

const seedClientNames = <String, String>{
  'client-2': 'Ananya Rao',
  'client-3': 'Rohan Mehta',
  'client-4': 'Kavya Nair',
  'client-5': 'Sara Khan',
};

/// Demo diary around [now], so the staff calendar and Priya's bookings are never empty.
/// Times stay inside every open day's hours; salons are closed on Sundays.
List<Booking> seedBookings(DateTime now) {
  final day1 = _openDay(now, 0);
  final day2 = _openDay(day1, 1);

  return [
    _booking(day1, 10, 0, 150, 'salon-noor', 'noor-color', 'stylist-meera', 'client-2'),
    _booking(day1, 14, 0, 60, 'salon-noor', 'noor-cut', 'stylist-meera', 'client-4'),
    _booking(day1, 11, 0, 60, 'salon-noor', 'noor-cut', 'stylist-arun', 'client-3'),
    _booking(day1, 13, 0, 45, 'salon-noor', 'noor-blow', 'stylist-arun', 'client-5'),
    _booking(day2, 12, 0, 60, 'salon-noor', 'noor-cut', 'stylist-meera', 'client-3'),
    _booking(day2, 14, 0, 45, 'salon-noor', 'noor-blow', 'stylist-arun', 'client-2'),
    _booking(_openDay(day2, 2), 11, 30, 50, 'salon-bloom', 'bloom-gloss', 'stylist-leela', 'client-1'),
    _booking(_openDay(now, -12), 12, 0, 45, 'salon-quiet', 'quiet-cut', 'stylist-kabir', 'client-1'),
  ];
}

/// The first day at least [offset] days from [from] that is not a Sunday.
DateTime _openDay(DateTime from, int offset) {
  final day = DateTime(from.year, from.month, from.day + offset);
  return day.weekday == DateTime.sunday ? DateTime(day.year, day.month, day.day + 1) : day;
}

/// Past visits become completed when the repository syncs statuses.
Booking _booking(
  DateTime day,
  int hour,
  int minute,
  int durationMinutes,
  String salonId,
  String serviceId,
  String stylistId,
  String clientId,
) {
  final start = DateTime(day.year, day.month, day.day, hour, minute);
  return Booking(
    id: 'seed-$stylistId-${start.microsecondsSinceEpoch}',
    salonId: salonId,
    serviceId: serviceId,
    stylistId: stylistId,
    clientId: clientId,
    start: start,
    end: start.add(Duration(minutes: durationMinutes)),
    status: BookingStatus.upcoming,
  );
}
