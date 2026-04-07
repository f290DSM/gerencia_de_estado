import 'package:flutter/material.dart';
import 'package:gerencia_de_estado/counter_provider.dart';
import 'package:gerencia_de_estado/pages/counte_page.dart';
import 'package:gerencia_de_estado/pages/home_page.dart';
import 'package:gerencia_de_estado/pages/login_page.dart';
import 'package:gerencia_de_estado/pages/other_page.dart';
import 'package:gerencia_de_estado/pages/theme_config.dart';

void main() {
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final redVioletColor = Color(0xFFC71585);
  int counter = 0;

  void increment() {
    setState(() {
      counter++;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return CounterProvider(
      counter: counter, 
      increment: increment,
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: redVioletColor),
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            backgroundColor: redVioletColor,
            foregroundColor: Colors.white,
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomePage(),
          '/counter': (context) => const CounterPage(),
          '/theme': (context) => const ThemeConfigurationPage(),
          '/login': (context) => const LoginPage(),
          '/other': (context) => const OtherPage(),
        },
      ),
    );
  }
}
