import '../entities/booking_entity.dart';

abstract class BookingRepository {
  Future<List<BookingEntity>> getMyBookings();

  Future<BookingEntity> createBooking({
    required String locationId,
    required String date,
    required String slotTime,
  });
}
