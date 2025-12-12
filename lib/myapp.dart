import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'src/core/application/app_state.dart';
import 'src/core/network/http_client.dart';

import 'src/features/auth/data/datasource/auth_remote_datasource.dart';
import 'src/features/auth/data/repository/auth_repository_impl.dart';
import 'src/features/auth/domain/repository/auth_repository.dart';
import 'src/features/auth/domain/use-cases/login_usecase.dart';
import 'src/features/auth/domain/use-cases/register_usecase.dart';

import 'src/features/location/data/datasource/location_remote_datasource.dart';
import 'src/features/location/data/repository/location_repository_impl.dart';
import 'src/features/location/domain/repository/location_repository.dart';
import 'src/features/location/domain/use-cases/get_all_locations.dart';
import 'src/features/location/domain/use-cases/get_location_details.dart';
import 'src/features/location/presentation/providers/location_detail_provider.dart';
import 'src/features/location/presentation/providers/locations_list_provider.dart';

import 'src/features/booking/data/datasource/booking_remote_datasource.dart';
import 'src/features/booking/data/repository/booking_repository_impl.dart';
import 'src/features/booking/domain/repository/booking_repository.dart';
import 'src/features/booking/domain/use-cases/get_my_bookings.dart';
import 'src/features/booking/domain/use-cases/create_booking.dart';
import 'src/features/booking/presentation/providers/my_bookings_provider.dart';

import 'src/core/router/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final httpClient = HttpClient();

    final authRemote = AuthRemoteDataSourceImpl(client: httpClient);
    final authRepository = AuthRepositoryImpl(remoteDataSource: authRemote);
    final loginUseCase = LoginUseCase(authRepository);
    final registerUseCase = RegisterUseCase(authRepository);

    final locationRemote = LocationRemoteDataSourceImpl(client: httpClient);
    final locationRepository = LocationRepositoryImpl(remoteDataSource: locationRemote);
    final getAllLocations = GetAllLocations(locationRepository);
    final getLocationDetails = GetLocationDetailsUseCase(locationRepository);

    final bookingRemote = BookingRemoteDataSourceImpl(client: httpClient);
    final bookingRepository = BookingRepositoryImpl(remoteDataSource: bookingRemote);
    final getMyBookings = GetMyBookings(bookingRepository);
    final createBooking = CreateBooking(bookingRepository);

    return DevicePreview(
      enabled: kDebugMode,
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AppState(
              loginUseCase: loginUseCase,
              registerUseCase: registerUseCase,
            ),
          ),
          ChangeNotifierProvider(
            create: (_) => LocationsListProvider(
              getAllLocationsUseCase: getAllLocations,
            ),
          ),
          ChangeNotifierProvider(
            create: (_) => LocationDetailProvider(
              getLocationDetailsUseCase: getLocationDetails,
              createBookingUseCase: createBooking,
            ),
          ),
          ChangeNotifierProvider(
            create: (_) => MyBookingsProvider(
              getMyBookingsUseCase: getMyBookings,
            ),
          ),
        ],
        child: _buildMaterialApp(),
      ),
    );
  }

  Widget _buildMaterialApp() {
    return Builder(
      builder: (context) {
        final appState = context.read<AppState>();
        final router = AppRouter(appState: appState).router;

        return MaterialApp.router(
          title: 'GYM',
          debugShowCheckedModeBanner: false,

          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,

          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', 'US'),
            Locale('es', 'ES'),
          ],

          routerConfig: router,
        );
      },
    );
  }
}
