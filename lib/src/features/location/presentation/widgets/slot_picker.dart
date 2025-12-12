import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/slot_entity.dart';
import '../providers/location_detail_provider.dart';

class SlotPicker extends StatelessWidget {
  const SlotPicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocationDetailProvider>();
    final slots = provider.location?.availableSlots ?? [];
    final selectedSlot = provider.selectedSlot;

    if (slots.isEmpty) {
      return const Center(
        child: Text('No hay horarios disponibles para esta fecha.'),
      );
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.5,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: slots.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final slot = slots[index];
        final isSelected = selectedSlot?.id == slot.id;

        return _buildSlotChip(context, provider, slot, isSelected);
      },
    );
  }

  Widget _buildSlotChip(
      BuildContext context, LocationDetailProvider provider, SlotEntity slot, bool isSelected) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool canSelect = slot.isAvailable;

    Color backgroundColor = colorScheme.surfaceVariant.withOpacity(0.5);
    Color labelColor = colorScheme.onSurfaceVariant;
    BorderSide borderSide = BorderSide.none;

    if (canSelect) {
      if (isSelected) {
        backgroundColor = colorScheme.primary;
        labelColor = colorScheme.onPrimary;
      } else {
        backgroundColor = colorScheme.primaryContainer.withOpacity(0.3);
        labelColor = colorScheme.onPrimaryContainer;
        borderSide = BorderSide(color: colorScheme.primary, width: 1);
      }
    } else {
      labelColor = colorScheme.onSurface.withOpacity(0.4);
      backgroundColor = colorScheme.onSurface.withOpacity(0.1);
    }

    return RawChip(
      label: Text(slot.time),
      labelStyle: TextStyle(
        color: labelColor,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      backgroundColor: backgroundColor,
      side: borderSide,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onPressed: canSelect ? () => provider.selectSlot(slot) : null,
    );
  }
}