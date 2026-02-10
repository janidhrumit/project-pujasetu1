import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pujasetu1/core/router/app_router.dart'; // ⭐ MUST

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false, // ⭐ ADD THIS
      routerConfig: router,
      title: 'Puja Booking App',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
    );
  }
}
