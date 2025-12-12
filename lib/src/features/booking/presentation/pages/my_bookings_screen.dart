import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/my_bookings_provider.dart';
import '../widgets/booking_card.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({Key? key}) : super(key: key);

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyBookingsProvider>().fetchMyBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyBookingsProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Mis Reservas'),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(MyBookingsProvider provider) {
    switch (provider.status) {
      case BookingsStatus.initial:
      case BookingsStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case BookingsStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Error al cargar tus reservas:\n${provider.errorMessage}',
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        );

      case BookingsStatus.loaded:
        if (provider.bookings.isEmpty) {
          return const Center(
            child: Text(
              'Aún no tienes reservas.',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () => provider.fetchMyBookings(),
          child: ListView.builder(
            itemCount: provider.bookings.length,
            itemBuilder: (context, index) {
              final booking = provider.bookings[index];
              return BookingCard(booking: booking);
            },
          ),
        );

      default:
        return const Center(child: Text('Estado desconocido.'));
    }
  }
}
