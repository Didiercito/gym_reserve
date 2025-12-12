import 'package:uuid/uuid.dart';
import '../../domain/entities/slot_entity.dart';

class SlotModel extends SlotEntity {
  SlotModel({
    required String id,
    required String time,
    required bool isAvailable,
  }) : super(id: id, time: time, isAvailable: isAvailable);

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: const Uuid().v4(),
      time: json['time'] as String,
      isAvailable: json['available'] as bool,
    );
  }
}