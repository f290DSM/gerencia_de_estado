import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gerencia_de_estado/pages/counte_page.dart';
import 'package:gerencia_de_estado/pages/home_page.dart';
import 'package:gerencia_de_estado/pages/login_page.dart';
import 'package:gerencia_de_estado/pages/providers/app_providers.dart';
import 'package:gerencia_de_estado/pages/theme_config.dart';

void main() {
  runApp(ProviderScope(child: App()));
}

class App extends ConsumerWidget {
  App({super.key});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ref.watch(colorSchemeProvider),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: ref.watch(colorSchemeProvider).primary,
          foregroundColor: ref.watch(colorSchemeProvider).onPrimary,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/counter': (context) => const CounterPage(),
        '/theme': (context) => const ThemeConfigurationPage(),
        '/login': (context) => const LoginPage(),
      },
    );
  }
}
