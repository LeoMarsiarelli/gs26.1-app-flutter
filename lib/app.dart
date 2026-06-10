import 'package:flutter/material.dart';
import 'navigation/routes.dart';
import 'screens/alertas_screen.dart';
import 'screens/detalhe_propriedade_screen.dart';
import 'screens/home_screen.dart';
import 'screens/intro_screen.dart';
import 'screens/propriedades_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class AgroOrbitalApp extends StatelessWidget {
  const AgroOrbitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroOrbital',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: _gerarRota,
    );
  }

  Route<dynamic>? _gerarRota(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
      case AppRoutes.intro:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const IntroScreen(),
        );
      case AppRoutes.home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );
      case AppRoutes.propriedades:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const PropriedadesScreen(),
        );
      case AppRoutes.detalhePropriedade:
        final id = settings.arguments as int? ?? 0;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => DetalhePropriedadeScreen(propriedadeId: id),
        );
      case AppRoutes.alertas:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AlertasScreen(),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Rota nao encontrada'))),
        );
    }
  }
}
