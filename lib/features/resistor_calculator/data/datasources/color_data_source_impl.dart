/// Define el contrato para la fuente de datos de los colores de resistencias.
abstract class ColorDataSource {
  /// Obtiene el mapa de colores de resistencias con sus valores asociados.
  Map<String, dynamic> getResistorColorMap();
}

/// Implementación concreta de [ColorDataSource] que devuelve un mapa estático y harcodeado.
class ColorDataSourceImpl implements ColorDataSource {
  /// El mapa estático y constante con los datos del código de colores.
  static const Map<String, Map<String, num?>> _colorMap = {
    'black': {'value': 0, 'multiplier': 1, 'tolerance': null},
    'brown': {'value': 1, 'multiplier': 10, 'tolerance': 1},
    'red': {'value': 2, 'multiplier': 100, 'tolerance': 2},
    'orange': {'value': 3, 'multiplier': 1000, 'tolerance': null},
    'yellow': {'value': 4, 'multiplier': 10000, 'tolerance': null},
    'green': {'value': 5, 'multiplier': 100000, 'tolerance': 0.5},
    'blue': {'value': 6, 'multiplier': 1000000, 'tolerance': 0.25},
    'violet': {'value': 7, 'multiplier': 10000000, 'tolerance': 0.1},
    'grey': {'value': 8, 'multiplier': 100000000, 'tolerance': 0.05},
    'white': {'value': 9, 'multiplier': 1000000000, 'tolerance': null},
    'gold': {'value': null, 'multiplier': 0.1, 'tolerance': 5},
    'silver': {'value': null, 'multiplier': 0.01, 'tolerance': 10},
    'none': {'value': null, 'multiplier': null, 'tolerance': 20},
  };

  @override
  Map<String, dynamic> getResistorColorMap() {
    // Devuelve el mapa estático. La llamada es síncrona.
    return _colorMap;
  }
}
