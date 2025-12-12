import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../booking/presentation/providers/my_bookings_provider.dart';
import '../providers/location_detail_provider.dart';
import '../widgets/slot_picker.dart';

class LocationDetailScreen extends StatefulWidget {
  final String locationId;

  const LocationDetailScreen({Key? key, required this.locationId})
      : super(key: key);

  @override
  State<LocationDetailScreen> createState() => _LocationDetailScreenState();
}

class _LocationDetailScreenState extends State<LocationDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<LocationDetailProvider>()
          .fetchLocationDetails(widget.locationId);
    });
  }

  Future<void> _selectDate(BuildContext context, LocationDetailProvider provider) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      locale: const Locale('es', 'ES'),
    );

    if (picked != null && picked != provider.selectedDate) {
      provider.setSelectedDateAndFetchSlots(picked);
    }
  }

  void _handleBooking(BuildContext context) async {
    final provider = context.read<LocationDetailProvider>();

    final success = await provider.createBooking();

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('¡Reserva creada con éxito!'),
          backgroundColor: Colors.green[700],
        ),
      );
      context.read<MyBookingsProvider>().fetchMyBookings();
      context.pop();

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.bookingErrorMessage),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocationDetailProvider>();

    return Scaffold(
      body: _buildBody(provider),

      bottomNavigationBar: _buildBookingButton(provider),
    );
  }

  Widget _buildBody(LocationDetailProvider provider) {
    switch (provider.status) {
      case LocationDetailStatus.initial:
      case LocationDetailStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case LocationDetailStatus.error:
        return Center(
          child: Text(
            'Error al cargar el local:\n${provider.loadErrorMessage}',
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        );

      case LocationDetailStatus.loaded:
        if (provider.location == null) {
          return const Center(child: Text('Local no encontrado.'));
        }
        final location = provider.location!;

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 250.0,
              floating: false,
              pinned: true,
              stretch: true,
              backgroundColor: Theme.of(context).colorScheme.surface,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  location.name,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                background: Image.network(
                  location.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Center(child: Icon(Icons.broken_image)),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.description,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 24),

                    Text(
                      'Selecciona la fecha',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      leading: const Icon(Icons.calendar_today_rounded),
                      title: Text(
                        provider.selectedDate.day == DateTime.now().day
                            ? 'Hoy, ${MaterialLocalizations.of(context).formatMediumDate(provider.selectedDate)}'
                            : MaterialLocalizations.of(context).formatMediumDate(provider.selectedDate),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      onTap: () => _selectDate(context, provider),
                    ),
                    const Divider(height: 32),
                    Text(
                      'Selecciona el horario',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    const SlotPicker(),
                  ],
                ),
              ),
            ),
          ],
        );

      default:
        return const Center(child: Text('Estado desconocido.'));
    }
  }

  Widget? _buildBookingButton(LocationDetailProvider provider) {
    if (provider.status != LocationDetailStatus.loaded) {
      return null;
    }

    final bookingStatus = provider.bookingStatus;
    final isSlotSelected = provider.selectedSlot != null;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: FilledButton.icon(
        icon: bookingStatus == BookingStatus.loading
            ? const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
        )
            : const Icon(Icons.check_circle_outline_rounded),
        label: Text(
            bookingStatus == BookingStatus.loading
                ? 'Reservando...'
                : 'Confirmar Reserva'
        ),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: (isSlotSelected && bookingStatus != BookingStatus.loading)
            ? () => _handleBooking(context)
            : null,
      ),
    );
  }
}