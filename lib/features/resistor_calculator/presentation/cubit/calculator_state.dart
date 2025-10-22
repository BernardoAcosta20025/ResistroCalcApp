import 'package:equatable/equatable.dart';

/// Representa el estado para el [CalculatorCubit].
///
/// Es inmutable y usa [Equatable] para permitir comparaciones basadas en valores,
/// lo cual es crucial para que el BLoC determine si la UI necesita ser reconstruida.
class CalculatorState extends Equatable {
  final String bandA;
  final String bandB;
  final String bandC;
  final String bandD;
  final String resultValue;
  final String tolerance;

  /// Crea una instancia del estado de la calculadora.
  const CalculatorState({
    this.bandA = 'Black', // Valores iniciales por defecto
    this.bandB = 'Black',
    this.bandC = 'Black',
    this.bandD = 'Gold',
    this.resultValue = '0 Ω',
    this.tolerance = '±5%',
  });

  /// Crea una copia del estado actual con valores actualizados.
  CalculatorState copyWith({
    String? bandA,
    String? bandB,
    String? bandC,
    String? bandD,
    String? resultValue,
    String? tolerance,
  }) {
    return CalculatorState(
      bandA: bandA ?? this.bandA,
      bandB: bandB ?? this.bandB,
      bandC: bandC ?? this.bandC,
      bandD: bandD ?? this.bandD,
      resultValue: resultValue ?? this.resultValue,
      tolerance: tolerance ?? this.tolerance,
    );
  }

  @override
  List<Object> get props => [bandA, bandB, bandC, bandD, resultValue, tolerance];
}
