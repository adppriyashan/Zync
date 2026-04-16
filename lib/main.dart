import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zync/src/core/routing/app_router.dart';
import 'package:zync/src/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase (with placeholders for now)
  // await initializeSupabase();

  // Initialize Tuya SDK
  // await TuyaHomeSdkFlutter.instance.initSdk(
  //   'YOUR_TUYA_APP_KEY',
  //   'YOUR_TUYA_APP_SECRET',
  //   'YOUR_TUYA_PLUGIN_KEY', 
  //   isDebug: true,
  // );

  runApp(
    const ProviderScope(
      child: ZyncApp(),
    ),
  );
}

class ZyncApp extends ConsumerWidget {
  const ZyncApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Zync',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
