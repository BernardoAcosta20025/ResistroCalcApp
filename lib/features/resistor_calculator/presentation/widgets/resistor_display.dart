import 'package:flutter/material.dart';
import 'package:resistorcalcapp/core/theme/text_styles.dart';

/// Un widget para mostrar de forma destacada el valor calculado de la resistencia y su tolerancia.
class ResistorDisplay extends StatelessWidget {
  /// El valor final de la resistencia, formateado como String (ej. "10 kΩ").
  final String value;

  /// La tolerancia de la resistencia, formateada como String (ej. "±5%").
  final String tolerance;

  const ResistorDisplay({
    super.key,
    required this.value,
    required this.tolerance,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: AppTextStyles.resultValueStyle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8.0),
        Text(
          tolerance,
          style: AppTextStyles.bandInputStyle, // Usar un estilo ligeramente diferente para la tolerancia
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
