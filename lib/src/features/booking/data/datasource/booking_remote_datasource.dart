import 'dart:convert';
import '../../../../core/error/exception.dart';
import '../../../../core/network/http_client.dart';
import '../models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<List<BookingModel>> getMyBookings();

  Future<BookingModel> createBooking({
    required String locationId,
    required String date,
    required String slotTime,
  });
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final HttpClient client;

  BookingRemoteDataSourceImpl({required this.client});

  @override
  Future<List<BookingModel>> getMyBookings() async {
    final response = await client.get('bookings/my-bookings');

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => BookingModel.fromJson(json)).toList();
    } else {
      throw ServerException(
          json.decode(response.body)['message'] ?? 'Error desconocido'
      );
    }
  }

  @override
  Future<BookingModel> createBooking({
    required String locationId,
    required String date,
    required String slotTime,
  }) async {
    final body = {
      'locationId': locationId,
      'date': date,
      'slotTime': slotTime,
    };

    final response = await client.post('bookings', body: body);

    if (response.statusCode == 201 || response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return BookingModel.fromJson(jsonBody);
    }

    throw ServerException(
        json.decode(response.body)['message'] ?? 'Error desconocido'
    );
  }
}