/// Representa las cuatro bandas de color seleccionadas para el cálculo de una resistencia.
///
/// Esta es una clase de datos pura (entidad) en la capa de dominio.
class ResistorBands {
  /// El color de la primera banda (primer dígito significativo).
  final String bandA;

  /// El color de la segunda banda (segundo dígito significativo).
  final String bandB;

  /// El color de la tercera banda (multiplicador).
  final String bandC;

  /// El color de la cuarta banda (tolerancia).
  final String bandD;

  /// Crea una instancia de [ResistorBands].
  const ResistorBands({
    required this.bandA,
    required this.bandB,
    required this.bandC,
    required this.bandD,
  });
}
