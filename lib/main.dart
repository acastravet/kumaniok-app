import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/api_constants.dart';
import 'core/network/auth_interceptor.dart';
import 'core/network/dio_client.dart';
import 'core/router/app_router.dart';
import 'features/auth/presentation/providers/auth_notifier.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      overrides: [
        dioClientProvider.overrideWithValue(
          createDioClient(
            baseUrl: ApiConstants.baseUrl,
            authInterceptor: AuthInterceptor(),
          ),
        ),
      ],
      child: const KumaniokApp(),
    ),
  );
}

class KumaniokApp extends ConsumerWidget {
  const KumaniokApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Kumaniok',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00966B)),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
