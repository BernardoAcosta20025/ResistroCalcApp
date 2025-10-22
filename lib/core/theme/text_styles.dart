import 'package:flutter/material.dart';
import 'package:resistorcalcapp/core/theme/app_colors.dart';

/// Una clase para mantener los estilos de texto principales de la aplicación.
///
/// Esta clase no debe ser instanciada. Simplemente provee valores
/// estáticos y constantes de TextStyle para ser usados en la app.
class AppTextStyles {
  // El constructor privado previene la instanciación.
  AppTextStyles._();

  /// Estilo para el texto dentro de los campos de selección de bandas de color.
  static const TextStyle bandInputStyle = TextStyle(
    color: AppColors.onPrimaryColor,
    fontSize: 18.0,
    fontWeight: FontWeight.w500, // Un peso semi-normal
  );

  /// Estilo para el valor final de la resistencia calculada.
  static const TextStyle resultValueStyle = TextStyle(
    color: AppColors.onPrimaryColor,
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
  );
}
