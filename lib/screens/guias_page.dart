import 'package:flutter/material.dart';

class GuiasPage extends StatelessWidget {
  const GuiasPage({super.key});

  static const Color verde = Color(0xFF0B5E3C);
  static const Color verdeClaro = Color(0xFFE4F3E8);

  final List<Map<String, dynamic>> guias = const [
    {
      'titulo': 'Elementos de protección personal',
      'descripcion': 'Conoce cómo protegerte durante las labores agrícolas.',
      'icono': Icons.health_and_safety_rounded,
      'color': Color(0xFFDFF2E3),
      'contenido': [
        'Utiliza los elementos de protección indicados en la etiqueta del producto.',
        'Revisa que los elementos estén limpios y en buen estado.',
        'Evita utilizar prendas o equipos deteriorados.',
        'Sigue las instrucciones de uso y mantenimiento del fabricante.',
      ],
    },
    {
      'titulo': 'Antes de realizar una labor',
      'descripcion': 'Prepara tu espacio de trabajo y reduce los riesgos.',
      'icono': Icons.checklist_rounded,
      'color': Color(0xFFFFF1C2),
      'contenido': [
        'Identifica los posibles riesgos de la actividad.',
        'Lee las instrucciones y advertencias de los productos que vas a utilizar.',
        'Verifica que tienes los elementos de protección necesarios.',
        'Mantén alejados a niños, animales y personas ajenas a la labor.',
      ],
    },
    {
      'titulo': 'Higiene después de trabajar',
      'descripcion': 'Hábitos de limpieza después de las actividades agrícolas.',
      'icono': Icons.wash_rounded,
      'color': Color(0xFFDDEFF9),
      'contenido': [
        'Lávate las manos después de terminar la actividad.',
        'Evita llevarte las manos contaminadas a la cara.',
        'Cambia la ropa de trabajo y mantenla separada de la ropa limpia.',
        'Sigue las instrucciones de limpieza de los elementos de protección.',
      ],
    },
    {
      'titulo': 'Almacenamiento seguro',
      'descripcion': 'Aprende a conservar los productos de manera segura.',
      'icono': Icons.inventory_2_rounded,
      'color': Color(0xFFE6E8FA),
      'contenido': [
        'Conserva los productos en sus envases originales y con sus etiquetas.',
        'Almacénalos en un lugar seguro, ventilado y de acceso restringido.',
        'Evita guardarlos junto a alimentos, bebidas o medicamentos.',
        'Mantén los productos fuera del alcance de niños y animales.',
      ],
    },
    {
      'titulo': 'Prevención de accidentes',
      'descripcion': 'Identifica situaciones que pueden poner en riesgo tu salud.',
      'icono': Icons.warning_amber_rounded,
      'color': Color(0xFFFFE8DF),
      'contenido': [
        'No improvises mezclas ni utilices productos sin identificar.',
        'Respeta las advertencias y restricciones de las etiquetas.',
        'Evita comer, beber o fumar durante la manipulación de productos.',
        'Detén la actividad si identificas una condición insegura.',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F2),
      appBar: AppBar(
        title: const Text(
          'Guías de seguridad',
          style: TextStyle(
            color: verde,
            fontWeight: FontWeight.w800,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: verde,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _encabezado(),
            const SizedBox(height: 24),
            const Text(
              'Aprende y protégete',
              style: TextStyle(
                color: verde,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Consulta estas recomendaciones para desarrollar tus labores agrícolas con mayor seguridad.',
              style: TextStyle(
                color: Color(0xFF3A4A41),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 18),
            ...guias.map((guia) => _tarjetaGuia(context, guia)),
            const SizedBox(height: 12),
            _notaImportante(),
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
          Icon(
            Icons.menu_book_rounded,
            color: Colors.white,
            size: 36,
          ),
          SizedBox(height: 12),
          Text(
            'Información para cuidar tu salud',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Encuentra recomendaciones prácticas de prevención y seguridad para el trabajo en el campo.',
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

  Widget _tarjetaGuia(
    BuildContext context,
    Map<String, dynamic> guia,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 9,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        leading: Container(
          width: 49,
          height: 49,
          decoration: BoxDecoration(
            color: guia['color'] as Color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            guia['icono'] as IconData,
            color: verde,
            size: 27,
          ),
        ),
        title: Text(
          guia['titulo'] as String,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 14,
            color: verde,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            guia['descripcion'] as String,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF3A4A41),
            ),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 17,
          color: verde,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalleGuiaPage(guia: guia),
            ),
          );
        },
      ),
    );
  }

  Widget _notaImportante() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1C2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: verde,
            size: 25,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Estas guías son material educativo general. Consulta siempre la etiqueta del producto y las indicaciones de las autoridades competentes.',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: verde,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetalleGuiaPage extends StatelessWidget {
  final Map<String, dynamic> guia;

  const DetalleGuiaPage({
    super.key,
    required this.guia,
  });

  static const Color verde = Color(0xFF0B5E3C);

  @override
  Widget build(BuildContext context) {
    final List<String> contenido =
        List<String>.from(guia['contenido'] as List);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F2),
      appBar: AppBar(
        title: const Text(
          'Detalle de la guía',
          style: TextStyle(
            color: verde,
            fontWeight: FontWeight.w800,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: verde,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: guia['color'] as Color,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                guia['icono'] as IconData,
                color: verde,
                size: 35,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              guia['titulo'] as String,
              style: const TextStyle(
                color: verde,
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              guia['descripcion'] as String,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF3A4A41),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Recomendaciones',
              style: TextStyle(
                color: verde,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            ...contenido.asMap().entries.map((entrada) {
              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: const Color(0xFFE4F3E8),
                      child: Text(
                        '${entrada.key + 1}',
                        style: const TextStyle(
                          color: verde,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        entrada.value,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          color: Color(0xFF26372D),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1C2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'Recuerda: la prevención es fundamental. Sigue siempre las instrucciones específicas de cada producto.',
                style: TextStyle(
                  color: verde,
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}