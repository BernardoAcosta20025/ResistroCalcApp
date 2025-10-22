import 'package:flutter/material.dart';
import 'package:resistorcalcapp/core/theme/app_colors.dart';
import 'package:resistorcalcapp/core/theme/text_styles.dart';

/// Un selector de banda de color para la calculadora de resistencias.
///
/// Permite al usuario elegir un color de una lista desplegable.
class ColorBandSelector extends StatelessWidget {
  /// La lista de colores disponibles para seleccionar.
  final List<String> availableColors;

  /// El color actualmente seleccionado.
  final String selectedColor;

  /// Callback que se invoca cuando el usuario selecciona un nuevo color.
  final ValueChanged<String> onChanged;

  const ColorBandSelector({
    super.key,
    required this.availableColors,
    required this.selectedColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: AppColors.primaryColor, // Fondo oscuro para el selector
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: AppColors.onPrimaryColor.withOpacity(0.5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedColor,
          dropdownColor: AppColors.primaryColor, // Color del menú desplegable
          style: AppTextStyles.bandInputStyle, // Estilo del texto seleccionado
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.onPrimaryColor),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
          items: availableColors.map<DropdownMenuItem<String>>((String color) {
            return DropdownMenuItem<String>(
              value: color,
              child: Text(
                color,
                style: AppTextStyles.bandInputStyle, // Estilo para los ítems del menú
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
