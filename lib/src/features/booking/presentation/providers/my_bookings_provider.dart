import 'package:flutter/material.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/use-cases/get_my_bookings.dart';

enum BookingsStatus { initial, loading, loaded, error }

class MyBookingsProvider with ChangeNotifier {
  final GetMyBookings getMyBookingsUseCase;

  MyBookingsProvider({required this.getMyBookingsUseCase});

  BookingsStatus _status = BookingsStatus.initial;
  List<BookingEntity> _bookings = [];
  String _errorMessage = '';

  BookingsStatus get status => _status;
  List<BookingEntity> get bookings => _bookings;
  String get errorMessage => _errorMessage;

  Future<void> fetchMyBookings() async {
    if (_status == BookingsStatus.loading) return;

    _status = BookingsStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final bookingsList = await getMyBookingsUseCase();
      _bookings = bookingsList;
      _status = BookingsStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _status = BookingsStatus.error;
    }
    notifyListeners();
  }
}