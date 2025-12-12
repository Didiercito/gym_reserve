import '../../domain/entities/booking_entity.dart';
import '../../domain/repository/booking_repository.dart';

class GetMyBookings {
  final BookingRepository repository;

  GetMyBookings(this.repository);

  Future<List<BookingEntity>> call() async {
    return await repository.getMyBookings();
  }
}