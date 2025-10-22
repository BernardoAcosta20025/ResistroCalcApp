import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistorcalcapp/core/theme/app_colors.dart';
import 'package:resistorcalcapp/core/theme/text_styles.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/cubit/calculator_cubit.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/cubit/calculator_state.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/widgets/color_band_selector.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/widgets/resistor_display.dart';

/// La página principal de la calculadora de resistencias.
///
/// Permite al usuario seleccionar los colores de las bandas y muestra el valor
/// de la resistencia calculado en tiempo real.
class ResistorCalculatorPage extends StatelessWidget {
  const ResistorCalculatorPage({super.key});

  // Listas de colores disponibles para cada tipo de banda.
  // En una aplicación más compleja, estas listas podrían venir del Cubit o de un repositorio.
  static const List<String> _bandColors = [
    'Black', 'Brown', 'Red', 'Orange', 'Yellow', 'Green', 'Blue', 'Violet', 'Grey', 'White'
  ];
  static const List<String> _multiplierColors = [
    'Black', 'Brown', 'Red', 'Orange', 'Yellow', 'Green', 'Blue', 'Violet', 'Grey', 'White', 'Gold', 'Silver'
  ];
  static const List<String> _toleranceColors = [
    'Brown', 'Red', 'Green', 'Blue', 'Violet', 'Grey', 'Gold', 'Silver', 'None'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background, // Usa el color de fondo del tema
      appBar: AppBar(
        title: const Text(
          'Resistor Calculator',
          style: TextStyle(color: AppColors.onPrimaryColor), // Título en color de contraste
        ),
        backgroundColor: AppColors.primaryColor, // Fondo oscuro para el AppBar
        centerTitle: true,
      ),
      body: BlocBuilder<CalculatorCubit, CalculatorState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Display del resultado de la resistencia
                ResistorDisplay(
                  value: state.resultValue,
                  tolerance: state.tolerance,
                ),
                const SizedBox(height: 32.0),
                // Selectores de bandas de color
                Column(
                  children: [
                    _buildBandSelector(
                      context,
                      label: 'Band A',
                      availableColors: _bandColors,
                      selectedColor: state.bandA,
                      onChanged: (color) => context.read<CalculatorCubit>().updateBandA(color),
                    ),
                    const SizedBox(height: 16.0),
                    _buildBandSelector(
                      context,
                      label: 'Band B',
                      availableColors: _bandColors,
                      selectedColor: state.bandB,
                      onChanged: (color) => context.read<CalculatorCubit>().updateBandB(color),
                    ),
                    const SizedBox(height: 16.0),
                    _buildBandSelector(
                      context,
                      label: 'Band C (Multiplier)',
                      availableColors: _multiplierColors,
                      selectedColor: state.bandC,
                      onChanged: (color) => context.read<CalculatorCubit>().updateBandC(color),
                    ),
                    const SizedBox(height: 16.0),
                    _buildBandSelector(
                      context,
                      label: 'Band D (Tolerance)',
                      availableColors: _toleranceColors,
                      selectedColor: state.bandD,
                      onChanged: (color) => context.read<CalculatorCubit>().updateBandD(color),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBandSelector(
    BuildContext context, {
    required String label,
    required List<String> availableColors,
    required String selectedColor,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bandInputStyle.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8.0),
        ColorBandSelector(
          availableColors: availableColors,
          selectedColor: selectedColor,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
