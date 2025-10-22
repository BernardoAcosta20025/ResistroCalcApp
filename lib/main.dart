import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:resistorcalcapp/core/theme/app_theme.dart';
import 'package:resistorcalcapp/features/resistor_calculator/data/datasources/color_data_source_impl.dart';
import 'package:resistorcalcapp/features/resistor_calculator/data/repositories/resistor_color_repository_impl.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/repositories/resistor_color_repository.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/usecases/calculate_resistor_value_usecase.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/cubit/calculator_cubit.dart';
import 'package:resistorcalcapp/features/resistor_calculator/presentation/pages/resistor_calculator_page.dart';

// Instancia global de GetIt para la inyección de dependencias.
final GetIt sl = GetIt.instance;

/// Configura todas las dependencias de la aplicación.
void setupLocator() {
  // Datasources
  sl.registerLazySingleton<ColorDataSource>(() => ColorDataSourceImpl());

  // Repositories
  sl.registerLazySingleton<ResistorColorRepository>(
      () => ResistorColorRepositoryImpl(sl()));

  // Use Cases
  sl.registerLazySingleton<CalculateResistorValueUseCase>(
      () => CalculateResistorValueUseCase(sl()));

  // Cubits (usamos registerFactory porque los Cubits pueden tener un ciclo de vida más corto)
  sl.registerFactory<CalculatorCubit>(() => CalculatorCubit(sl()));
}

void main() {
  setupLocator(); // Configura las dependencias antes de ejecutar la app.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CalculatorCubit>(
      // Crea una instancia del CalculatorCubit usando GetIt.
      create: (_) => sl<CalculatorCubit>(),
      child: MaterialApp(
        title: 'Resistor Calculator',
        debugShowCheckedModeBanner: false, // Oculta el banner de depuración.
        theme: appTheme, // Aplica el tema definido en core/theme/app_theme.dart.
        home: const ResistorCalculatorPage(), // Establece la página principal.
      ),
    );
  }
}