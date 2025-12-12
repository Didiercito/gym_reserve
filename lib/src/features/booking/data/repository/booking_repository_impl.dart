import '../../../../core/error/exception.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repository/booking_repository.dart';
import '../datasource/booking_remote_datasource.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<BookingEntity>> getMyBookings() async {
    try {
      final bookingModels = await remoteDataSource.getMyBookings();
      return bookingModels;
    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }

  @override
  Future<BookingEntity> createBooking({
    required String locationId,
    required String date,
    required String slotTime,
  }) async {
    try {
      final bookingModel = await remoteDataSource.createBooking(
        locationId: locationId,
        date: date,
        slotTime: slotTime,
      );
      return bookingModel;
    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }
}
