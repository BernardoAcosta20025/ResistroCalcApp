import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/entities/resistor_bands.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/usecases/calculate_resistor_value_usecase.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/cubit/calculator_state.dart';

/// Cubit responsable de gestionar el estado de la calculadora de resistencias.
class CalculatorCubit extends Cubit<CalculatorState> {
  final CalculateResistorValueUseCase _calculateResistorValueUseCase;

  /// Constructor del Cubit.
  /// Inicializa el estado con valores por defecto y ejecuta el cálculo inicial.
  CalculatorCubit(this._calculateResistorValueUseCase)
      : super(const CalculatorState()) {
    _calculateValue(); // Realiza el cálculo inicial al crear el Cubit.
  }

  /// Actualiza el color de la Banda A y recalcula el valor.
  void updateBandA(String color) {
    emit(state.copyWith(bandA: color));
    _calculateValue();
  }

  /// Actualiza el color de la Banda B y recalcula el valor.
  void updateBandB(String color) {
    emit(state.copyWith(bandB: color));
    _calculateValue();
  }

  /// Actualiza el color de la Banda C (multiplicador) y recalcula el valor.
  void updateBandC(String color) {
    emit(state.copyWith(bandC: color));
    _calculateValue();
  }

  /// Actualiza el color de la Banda D (tolerancia) y recalcula el valor.
  void updateBandD(String color) {
    emit(state.copyWith(bandD: color));
    _calculateValue();
  }

  /// Método privado para ejecutar el caso de uso de cálculo y emitir el nuevo estado.
  Future<void> _calculateValue() async {
    final resistorBands = ResistorBands(
      bandA: state.bandA,
      bandB: state.bandB,
      bandC: state.bandC,
      bandD: state.bandD,
    );

    final result = await _calculateResistorValueUseCase(resistorBands);

    emit(state.copyWith(
      resultValue: result['value'],
      tolerance: result['tolerance'],
    ));
  }
}
