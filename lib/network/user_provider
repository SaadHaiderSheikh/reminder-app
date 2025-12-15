import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final userIdProvider = StateProvider<int>((ref) {
  // Initial value
  return 1;
});

// Provider to load userId from storage
final loadUserIdProvider = FutureProvider<void>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final savedUserId = prefs.getInt('user_id') ?? 1;
  ref.read(userIdProvider.notifier).state = savedUserId;
});