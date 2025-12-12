import '../../domain/entities/booking_entity.dart';
import '../../domain/repository/booking_repository.dart';

class CreateBooking {
  final BookingRepository repository;

  CreateBooking(this.repository);

  Future<BookingEntity> call({
    required String locationId,
    required String date,
    required String slotTime,
  }) async {
    return await repository.createBooking(
      locationId: locationId,
      date: date,
      slotTime: slotTime,
    );
  }
}
