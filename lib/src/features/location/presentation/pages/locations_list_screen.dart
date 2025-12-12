import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:app_reserva_gym/src/core/router/routes.dart';
import 'package:app_reserva_gym/src/core/application/app_state.dart';
import '../providers/locations_list_provider.dart';
import '../widgets/location_card.dart';

class LocationsListScreen extends StatefulWidget {
  const LocationsListScreen({Key? key}) : super(key: key);

  @override
  State<LocationsListScreen> createState() => _LocationsListScreenState();
}

class _LocationsListScreenState extends State<LocationsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationsListProvider>().fetchLocations();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocationsListProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar Locales'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            onPressed: () {
              context.pushNamed(AppRoutes.myBookings);
            },
            tooltip: 'Mis Reservas',
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await context.read<AppState>().logout();
              if (mounted) context.goNamed(AppRoutes.login);
            },
            tooltip: 'Cerrar Sesión',
          ),
        ],
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(LocationsListProvider provider) {
    switch (provider.status) {
      case LocationsListStatus.initial:
      case LocationsListStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case LocationsListStatus.error:
        return Center(
          child: Text(
            'Error al cargar locales:\n${provider.errorMessage}',
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        );

      case LocationsListStatus.loaded:
        if (provider.locations.isEmpty) {
          return const Center(child: Text('No hay locales disponibles.'));
        }

        return RefreshIndicator(
          onRefresh: () => provider.fetchLocations(),
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            itemCount: provider.locations.length,
            itemBuilder: (context, index) {
              final location = provider.locations[index];
              return LocationCard(
                location: location,
                onTap: () {
                  context.pushNamed(
                    AppRoutes.locationDetail,
                    pathParameters: {
                      'id': location.id.toString(),
                    },
                  );
                },
              );
            },
          ),
        );
      default:
        return const Center(child: Text('Estado desconocido.'));
    }
  }
}