import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/actividad_model.dart';
import '../services/almacenamiento_service.dart';

class MiCampoPage extends StatefulWidget {
  const MiCampoPage({super.key});

  @override
  State<MiCampoPage> createState() => _MiCampoPageState();
}

class _MiCampoPageState extends State<MiCampoPage> {
  static const Color verde = Color(0xFF0B5E3C);
  static const Color verdeClaro = Color(0xFFE4F3E8);

  final AlmacenamientoService almacenamiento = AlmacenamientoService();

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController observacionesController =
      TextEditingController();

  List<Actividad> actividades = [];

  DateTime fechaSeleccionada = DateTime.now();

  bool cargando = true;
  bool guardando = false;

  @override
  void initState() {
    super.initState();
    cargarActividades();
  }

  @override
  void dispose() {
    nombreController.dispose();
    observacionesController.dispose();
    super.dispose();
  }

  Future<void> cargarActividades() async {
    final registros = await almacenamiento.obtenerActividades();

    if (!mounted) return;

    setState(() {
      actividades = registros;
      cargando = false;
    });
  }

  String formatearFecha(DateTime fecha) {
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  Future<void> seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaSeleccionada,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      helpText: 'Selecciona la fecha de la actividad',
    );

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  Future<void> guardarActividad() async {
    final nombre = nombreController.text.trim();
    final observaciones = observacionesController.text.trim();

    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe el nombre de la actividad.'),
        ),
      );
      return;
    }

    setState(() {
      guardando = true;
    });

    final actividad = Actividad(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nombre: nombre,
      fecha: fechaSeleccionada,
      observaciones: observaciones,
    );

    final resultado = await almacenamiento.guardarActividad(actividad);

    if (!mounted) return;

    setState(() {
      guardando = false;
    });

    if (resultado) {
      nombreController.clear();
      observacionesController.clear();

      fechaSeleccionada = DateTime.now();

      await cargarActividades();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Actividad guardada correctamente.'),
          backgroundColor: verde,
        ),
      );
    }
  }

  Future<void> eliminarActividad(Actividad actividad) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar registro'),
        content: Text('¿Deseas eliminar "${actividad.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    await almacenamiento.eliminarActividad(actividad.id);

    if (!mounted) return;

    await cargarActividades();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F2),
      appBar: AppBar(
        title: const Text(
          'Mi campo',
          style: TextStyle(
            color: verde,
            fontWeight: FontWeight.w800,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: verde,
        elevation: 0,
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator(color: verde))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _encabezado(),
                  const SizedBox(height: 22),
                  _formulario(),
                  const SizedBox(height: 28),
                  _tituloRegistros(),
                  const SizedBox(height: 12),
                  _listaActividades(),
                ],
              ),
            ),
    );
  }

  Widget _encabezado() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: verde,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.agriculture_rounded, color: Colors.white, size: 34),
          SizedBox(height: 10),
          Text(
            'Tu campo, tus registros',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Registra las actividades y lleva un seguimiento de las labores realizadas.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _formulario() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nueva actividad',
            style: TextStyle(
              color: verde,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Nombre de la actividad',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: nombreController,
            decoration: InputDecoration(
              hintText: 'Ej. Aplicación de fertilizante',
              prefixIcon: const Icon(Icons.edit_note_rounded),
              filled: true,
              fillColor: const Color(0xFFF5F8F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Fecha de la actividad',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 7),
          InkWell(
            onTap: seleccionarFecha,
            borderRadius: BorderRadius.circular(13),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F8F5),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month_rounded, color: verde),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      formatearFecha(fechaSeleccionada),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Observaciones',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: observacionesController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Escribe información adicional...',
              filled: true,
              fillColor: const Color(0xFFF5F8F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              onPressed: guardando ? null : guardarActividad,
              style: FilledButton.styleFrom(
                backgroundColor: verde,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: guardando
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(
                guardando ? 'Guardando...' : 'Guardar actividad',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tituloRegistros() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Mis actividades',
            style: TextStyle(
              color: verde,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: verdeClaro,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${actividades.length} registros',
            style: const TextStyle(
              color: verde,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _listaActividades() {
    if (actividades.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 45,
              color: Colors.grey,
            ),
            SizedBox(height: 10),
            Text(
              'Todavía no tienes actividades registradas.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 5),
            Text(
              'Tus registros aparecerán aquí.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      );
    }

    return Column(
      children: actividades.map((actividad) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: verdeClaro,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.agriculture_rounded,
                  color: verde,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      actividad.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      formatearFecha(actividad.fecha),
                      style: const TextStyle(
                        color: verde,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (actividad.observaciones.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Text(
                        actividad.observaciones,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  eliminarActividad(actividad);
                },
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}