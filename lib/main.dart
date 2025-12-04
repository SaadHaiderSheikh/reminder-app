import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/controller/forget_password_controller.dart';
import 'package:flutter_app/Auth/controller/signup_provider.dart';
import 'package:flutter_app/Auth/login_screen.dart';
import 'package:flutter_app/provider/lead_filter_provider.dart';
import 'package:flutter_app/provider/recent_activity_provider.dart';
import 'package:flutter_app/view/dashboard.dart';
import 'package:flutter_app/view/home_screen.dart';
import 'package:flutter_app/notification_service.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/splash_screen.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'Auth/controller/login_provider.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();         
  tz.setLocalLocation(tz.getLocation('Asia/Karachi')); 
  await LocalPush.ensureInitialized(); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReminderProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => SignupProvider()),
        ChangeNotifierProvider(create: (_) => ForgetPasswordController()),
        ChangeNotifierProvider(create: (_) => RecentActivityProvider()),
        ChangeNotifierProvider(create: (_) => LeadFilterProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const Dashboard(),
      ),
    );
  }
}