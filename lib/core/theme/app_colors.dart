import 'package:flutter/material.dart';

/// Una clase para mantener los colores principales de la aplicación.
///
/// Esta clase no debe ser instanciada. Simplemente provee valores
/// estáticos y constantes de colores para ser usados en la app.
class AppColors {
  // El constructor privado previene la instanciación.
  AppColors._();

  /// El color primario de la aplicación.
  /// Valor hexadecimal: #1A1A1A
  static const Color primaryColor = Color(0xFF1A1A1A);

  /// El color para texto e íconos que se muestran sobre [primaryColor].
  /// Valor: Colors.white
  static const Color onPrimaryColor = Colors.white;
}
