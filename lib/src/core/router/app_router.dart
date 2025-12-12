import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/auth/presentation/pages/splash_screen.dart';
import '../../features/booking/presentation/pages/my_bookings_screen.dart';
import '../../features/location/presentation/pages/location_detail_screen.dart';
import '../../features/location/presentation/pages/locations_list_screen.dart';
import 'routes.dart';
import '../../core/application/app_state.dart';

class AppRouter {
  final AppState appState;

  AppRouter({required this.appState});

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashPath,
    refreshListenable: appState,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        name: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.loginPath,
        name: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerPath,
        name: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: AppRoutes.locationsPath,
        name: AppRoutes.locations,
        builder: (context, state) => const LocationsListScreen(),
        routes: [
          GoRoute(
            path: AppRoutes.locationDetailPath,
            name: AppRoutes.locationDetail,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return LocationDetailScreen(locationId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.myBookingsPath,
        name: AppRoutes.myBookings,
        builder: (context, state) => const MyBookingsScreen(),
      ),
    ],

    redirect: (context, state) {
      final authStatus = appState.status;
      final loc = state.matchedLocation;

      if (authStatus == AuthStatus.uninitialized) {
        return loc == AppRoutes.splashPath ? null : AppRoutes.splashPath;
      }

      if (authStatus == AuthStatus.unauthenticated) {
        if (loc == AppRoutes.loginPath || loc == AppRoutes.registerPath) {
          return null;
        }
        return AppRoutes.loginPath;
      }

      if (authStatus == AuthStatus.authenticated) {
        if (loc == AppRoutes.splashPath ||
            loc == AppRoutes.loginPath ||
            loc == AppRoutes.registerPath) {
          return AppRoutes.locationsPath;
        }
        return null;
      }

      return null;
    },
  );
}