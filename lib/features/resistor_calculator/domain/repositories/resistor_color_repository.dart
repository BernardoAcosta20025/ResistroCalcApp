/// La interfaz (contrato) para un repositorio que maneja los datos del código de colores de resistencias.
///
/// La capa de dominio define este contrato, y la capa de datos proporcionará una
/// implementación concreta.
abstract class ResistorColorRepository {
  /// Obtiene el mapa de colores de resistencias con sus valores asociados.
  ///
  /// Devuelve un [Future] para abstraer la fuente de datos (que podría ser
  /// síncrona o asíncrona) y permitir flexibilidad a futuro.
  ///
  /// El mapa podría tener una estructura como:
  /// {
  ///   'black': {'value': 0, 'multiplier': 1, 'tolerance': null},
  ///   'brown': {'value': 1, 'multiplier': 10, 'tolerance': 1},
  ///   ...
  /// }
  Future<Map<String, dynamic>> getResistorColorMap();
}
