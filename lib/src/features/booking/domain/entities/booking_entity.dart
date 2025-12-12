class BookingEntity {
  final String id;
  final String date;
  final String slotTime;
  final String locationName;
  final String locationImageUrl;

  BookingEntity({
    required this.id,
    required this.date,
    required this.slotTime,
    required this.locationName,
    required this.locationImageUrl,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is BookingEntity &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              date == other.date &&
              slotTime == other.slotTime &&
              locationName == other.locationName &&
              locationImageUrl == other.locationImageUrl;

  @override
  int get hashCode =>
      id.hashCode ^
      date.hashCode ^
      slotTime.hashCode ^
      locationName.hashCode ^
      locationImageUrl.hashCode;
}