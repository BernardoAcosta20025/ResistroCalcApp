import 'package:flutter/material.dart';
import 'package:resistorcalcapp/core/theme/app_colors.dart';
import 'package:resistorcalcapp/core/theme/button_styles.dart';

/// El tema principal de la aplicación.
final ThemeData appTheme = ThemeData(
  // Habilita el diseño de Material 3.
  useMaterial3: true,

  // Genera el esquema de colores a partir de un color semilla.
  // Material 3 usa esto para crear una paleta de colores armoniosa para toda la app.
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryColor,
    // Opcionalmente, puedes sobreescribir colores específicos del esquema generado.
    // Por ejemplo, podemos hacer que el fondo principal sea oscuro como el primario.
    background: AppColors.primaryColor,
    // Aseguramos que el brillo general del tema sea oscuro.
    brightness: Brightness.dark,
  ),

  // Define el tema por defecto para los ElevatedButton.
  // Ahora, todos los ElevatedButton en la app usarán este estilo sin necesidad de aplicarlo manualmente.
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: AppButtonStyles.elevatedButtonStyle,
  ),

  // Aquí podrías definir otros temas por defecto, como:
  // textTheme: ...,
  // appBarTheme: ...,
);
