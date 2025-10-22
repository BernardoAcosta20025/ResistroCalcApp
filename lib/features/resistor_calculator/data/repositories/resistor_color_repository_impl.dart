import 'package:resistorcalcapp/features/resistor_calculator/data/datasources/color_data_source_impl.dart';
import 'package:resistorcalcapp/features/resistor_calculator/domain/repositories/resistor_color_repository.dart';

/// Implementación concreta de [ResistorColorRepository].
///
/// Esta clase es responsable de obtener los datos de la fuente de datos
/// y convertirlos si es necesario antes de pasarlos a la capa de dominio.
class ResistorColorRepositoryImpl implements ResistorColorRepository {
  final ColorDataSource _dataSource;

  ResistorColorRepositoryImpl(this._dataSource);

  @override
  Future<Map<String, dynamic>> getResistorColorMap() async {
    // Simplemente devuelve el mapa de la fuente de datos.
    // En un escenario real, aquí podría haber lógica de mapeo de DTOs a entidades,
    // manejo de errores de red, caché, etc.
    return _dataSource.getResistorColorMap();
  }
}
