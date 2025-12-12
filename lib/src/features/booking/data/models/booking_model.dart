import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required String id,
    required String date,
    required String slotTime,
    required String locationName,
    required String locationImageUrl,
  }) : super(
    id: id,
    date: date,
    slotTime: slotTime,
    locationName: locationName,
    locationImageUrl: locationImageUrl,
  );

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'].toString(),
      date: json['date'],
      slotTime: json['slotTime'],
      locationName: json['locationName'],
      locationImageUrl: json['locationImageUrl'],
    );
  }
}