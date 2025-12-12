import 'slot_entity.dart';

class LocationEntity {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<SlotEntity>? availableSlots;

  LocationEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    this.availableSlots,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is LocationEntity &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              name == other.name &&
              description == other.description &&
              imageUrl == other.imageUrl &&
              _compareSlots(availableSlots, other.availableSlots);

  bool _compareSlots(List<SlotEntity>? a, List<SlotEntity>? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode {
    int slotsHash = 0;

    if (availableSlots != null) {
      for (var slot in availableSlots!) {
        slotsHash = slotsHash ^ slot.hashCode;
      }
    }

    return id.hashCode ^
    name.hashCode ^
    description.hashCode ^
    imageUrl.hashCode ^
    slotsHash;
  }
}
