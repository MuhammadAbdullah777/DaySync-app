import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/calendar_viewmodel.dart';
import 'views/splash_screen.dart';

void main() {
  runApp(const CalendarApp());
}

class CalendarApp extends StatelessWidget {
  const CalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalendarViewModel()),
      ],
      child: Builder(
        builder: (context) {
          final viewModel = context.watch<CalendarViewModel>();

          return MaterialApp(
            title: 'Professional Calendar App',
            debugShowCheckedModeBanner: false,
            themeMode: viewModel.themeMode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
