import 'package:flutter/material.dart';
import 'package:resistorcalcapp/core/theme/app_colors.dart';

/// Una clase para mantener los estilos de botones principales de la aplicación.
///
/// Esta clase no debe ser instanciada. Simplemente provee valores
/// estáticos y constantes de ButtonStyle para ser usados en la app.
class AppButtonStyles {
  // El constructor privado previene la instanciación.
  AppButtonStyles._();

  /// El estilo por defecto para los [ElevatedButton] de la aplicación.
  static const ButtonStyle elevatedButtonStyle = ButtonStyle(
    // Color de fondo del botón.
    backgroundColor: MaterialStatePropertyAll(AppColors.primaryColor),
    // Color del texto y el ícono del botón.
    foregroundColor: MaterialStatePropertyAll(AppColors.onPrimaryColor),
    padding: MaterialStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
    shape: MaterialStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
    textStyle: MaterialStatePropertyAll(
      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  );
}
