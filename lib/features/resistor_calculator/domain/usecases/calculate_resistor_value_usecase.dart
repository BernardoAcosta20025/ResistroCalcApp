import 'dart:math';

import 'package:resistorcalcapp/features/resistor_calculator/domain/entities/resistor_bands.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/repositories/resistor_color_repository.dart';

/// Caso de uso para calcular el valor de una resistencia a partir de sus bandas de color.
class CalculateResistorValueUseCase {
  final ResistorColorRepository _repository;

  CalculateResistorValueUseCase(this._repository);

  /// Ejecuta la lógica del caso de uso.
  ///
  /// Un `UseCase` en Dart a menudo implementa el método `call` para que la clase
  /// pueda ser invocada como si fuera una función.
  Future<Map<String, String>> call(ResistorBands bands) async {
    // 1. Obtiene el mapa de colores desde el repositorio.
    final colorMap = await _repository.getResistorColorMap();

    // 2. Extrae los valores numéricos de cada banda de color.
    // Se usa toLowerCase() para asegurar la compatibilidad de las claves.
    // NOTA: En una app real, aquí se añadiría un manejo de errores robusto.
    final bandAValue = colorMap[bands.bandA.toLowerCase()]?['value'] as int? ?? 0;
    final bandBValue = colorMap[bands.bandB.toLowerCase()]?['value'] as int? ?? 0;
    final multiplier = colorMap[bands.bandC.toLowerCase()]?['multiplier'] as num? ?? 1;
    final tolerance = colorMap[bands.bandD.toLowerCase()]?['tolerance'] as num?;

    // 3. Aplica la fórmula estándar para resistencias de 4 bandas.
    final rawValue = (10 * bandAValue + bandBValue) * multiplier;

    // 4. Formatea los valores de salida para ser legibles por el usuario.
    final formattedValue = _formatResistanceValue(rawValue.toDouble());
    final formattedTolerance = tolerance != null ? '±$tolerance%' : 'N/A';

    return {
      'value': formattedValue,
      'tolerance': formattedTolerance,
    };
  }

  /// Formatea un valor de resistencia numérico a un String con unidades (Ω, kΩ, MΩ).
  String _formatResistanceValue(double value) {
    if (value == 0) return '0 Ω';

    if (value >= 1000000000) {
      return '${(value / 1000000000).toStringAsPrecision(3)} GΩ';
    } else if (value >= 1000000) {
      return '${(value / 1000000).toStringAsPrecision(3)} MΩ';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsPrecision(3)} kΩ';
    } else {
      return '${value.toStringAsFixed(0)} Ω';
    }
  }
}
