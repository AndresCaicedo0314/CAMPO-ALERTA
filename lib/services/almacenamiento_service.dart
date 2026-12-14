import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/actividad_model.dart';

class AlmacenamientoService {
  static const String _claveActividades = 'actividades_campo_alerta';

  // Obtener todas las actividades guardadas.
  Future<List<Actividad>> obtenerActividades() async {
    final preferencias = await SharedPreferences.getInstance();

    final String? datos = preferencias.getString(_claveActividades);

    if (datos == null || datos.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> lista = jsonDecode(datos);

      return lista
          .map((elemento) => Actividad.fromJson(
                Map<String, dynamic>.from(elemento),
              ))
          .toList();
    } catch (e) {
      return [];
    }
  }

  // Guardar una nueva actividad.
  Future<bool> guardarActividad(Actividad actividad) async {
    final preferencias = await SharedPreferences.getInstance();

    final actividades = await obtenerActividades();

    actividades.insert(0, actividad);

    final String datos = jsonEncode(
      actividades.map((actividad) => actividad.toJson()).toList(),
    );

    return await preferencias.setString(_claveActividades, datos);
  }

  // Eliminar una actividad por su identificador.
  Future<bool> eliminarActividad(String id) async {
    final preferencias = await SharedPreferences.getInstance();

    final actividades = await obtenerActividades();

    actividades.removeWhere((actividad) => actividad.id == id);

    final String datos = jsonEncode(
      actividades.map((actividad) => actividad.toJson()).toList(),
    );

    return await preferencias.setString(_claveActividades, datos);
  }

  // Eliminar todos los registros.
  Future<bool> eliminarTodasLasActividades() async {
    final preferencias = await SharedPreferences.getInstance();

    return await preferencias.remove(_claveActividades);
  }
}