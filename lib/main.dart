import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/travel_provider.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/add_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TravelProvider()),
      ],
      child: const TravelBookApp(),
    ),
  );
}

class TravelBookApp extends StatelessWidget {
  const TravelBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TravelProvider>(context);

    return MaterialApp(
      title: 'TravelBook',
      themeMode: provider.themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        WidgetBuilder builder;
        switch (settings.name) {
          case '/splash':
            builder = (context) => const SplashScreen();
            break;
          case '/home':
            builder = (context) => const HomeScreen();
            break;
          case '/detail':
            builder = (context) => const DetailScreen();
            break;
          case '/add':
            builder = (context) => const AddScreen();
            break;
          case '/settings':
            builder = (context) => const SettingsScreen();
            break;
          case '/favorites':
            builder = (context) => const FavoritesScreen();
            break;
          default:
            builder = (context) => const SplashScreen();
        }

        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    );
  }
}
