import '../../domain/entities/location_entity.dart';
import '../../domain/entities/slot_entity.dart';
import 'slot_model.dart';

class LocationModel extends LocationEntity {
  LocationModel({
    required String id,
    required String name,
    required String description,
    required String imageUrl,
    List<SlotEntity>? availableSlots,
  }) : super(
    id: id,
    name: name,
    description: description,
    imageUrl: imageUrl,
    availableSlots: availableSlots,
  );

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    List<SlotEntity> slots = [];

    if (json['slots'] != null) {
      slots = (json['slots'] as List)
          .map((slotJson) => SlotModel.fromJson(slotJson))
          .toList();
    }

    return LocationModel(
      id: json['id'].toString(),
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      availableSlots: slots,
    );
  }
}