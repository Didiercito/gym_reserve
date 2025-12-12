class SlotEntity {
  final String id;
  final String time;
  final bool isAvailable;

  SlotEntity({
    required this.id,
    required this.time,
    required this.isAvailable,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is SlotEntity &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              time == other.time &&
              isAvailable == other.isAvailable;

  @override
  int get hashCode => id.hashCode ^ time.hashCode ^ isAvailable.hashCode;
}
