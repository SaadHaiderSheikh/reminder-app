import 'package:flutter_app/routes/bottom_navbar_route.dart';
import 'package:go_router/go_router.dart';

final List<GoRoute> appRoutes = [
  ...tripsRoutes,
  // other routes...
];

final GoRouter router = GoRouter(routes: appRoutes);
