import 'package:flutter/material.dart';
import 'package:flutter_app/bottom_navbar/bottom_nav_screen.dart';
import 'package:go_router/go_router.dart';

final List<GoRoute> tripsRoutes = [
  GoRoute(
    path: '/trips_bottom_navbar',
    name: 'Trips Bottom NavBar',
    builder: (BuildContext context, GoRouterState state) {
      final int initialIndex = state.extra as int? ?? 0;
      return BottomNavBarScreen(initialIndex: initialIndex);
    },
  ),
];
