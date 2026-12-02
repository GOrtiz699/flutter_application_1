import 'package:flutter/material.dart';

import 'screens/calculator_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

/*
 * StatelessWidget: la aplicación solo configura el tema y la pantalla inicial;
 * no necesita conservar ni modificar datos propios.
 * Recibe únicamente la configuración opcional de Widget mediante super.key.
 */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      // Cambio visual: aplica Material 3 oscuro con la paleta morada centralizada.
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.purpleStart,
          secondary: AppColors.equalsEnd,
          surface: AppColors.card,
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}
