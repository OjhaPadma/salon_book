import 'package:flutter_test/flutter_test.dart';
import 'package:salon_book/data/seed/seed_bookings.dart';
import 'package:salon_book/data/seed/seed_salons.dart';

void main() {
  test('demo bookings match real services and fit working hours on any weekday', () {
    for (var offset = 0; offset < 7; offset++) {
      for (final booking in seedBookings(DateTime(2026, 9, 7 + offset, 15))) {
        final salon = seedSalons.firstWhere((salon) => salon.id == booking.salonId);
        final service = salon.services.firstWhere((service) => service.id == booking.serviceId);
        final stylist = salon.stylists.firstWhere((stylist) => stylist.id == booking.stylistId);
        final window = stylist.workingHours.forWeekday(booking.start.weekday)!;

        expect(booking.end.difference(booking.start).inMinutes, service.durationMinutes);
        expect(booking.start.hour * 60 + booking.start.minute, greaterThanOrEqualTo(window.startMinutes));
        expect(booking.end.hour * 60 + booking.end.minute, lessThanOrEqualTo(window.endMinutes));
      }
    }
  });
}
