import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/guias_page.dart';
import 'screens/mi_campo_page.dart';

void main() {
  runApp(const CampoAlertaApp());
}

// ============================================================
// PALETA OFICIAL (Identidad de Campo Alerta)
// Verde principal  -> confianza, seguridad, campo
// Verde secundario -> naturaleza, cultivo, vida
// Amarillo alerta  -> prevención, atención, acción
// Blanco neutro    -> claridad, lectura, accesibilidad
// Rojo             -> SOLO emergencia (nunca decorativo)
// ============================================================
const Color verdePrincipal = Color(0xFF0B5E3C);
const Color verdeSecundario = Color(0xFF0BBF45);
const Color amarilloAlerta = Color(0xFFFFC107);
const Color blancoNeutro = Color(0xFFFFFFFF);
const Color rojoEmergencia = Color(0xFFE52529);
const Color textoSecundario = Color(0xFF3A4A41);

class CampoAlertaApp extends StatelessWidget {
  const CampoAlertaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CAMPO ALERTA',
      theme: ThemeData(
        useMaterial3: true,
        // Tipografía de marca: Montserrat (ver pubspec.yaml)
        fontFamily: 'Montserrat',
        colorScheme: ColorScheme.fromSeed(seedColor: verdePrincipal),
      ),
      home: const InicioPage(),
    );
  }
}

// ============================================================
// DATOS DE LOS MÓDULOS
// ============================================================
class Modulo {
  final IconData icono;
  final String titulo;
  final String descripcion;
  final Color fondo;
  final Color colorIcono;

  const Modulo({
    required this.icono,
    required this.titulo,
    required this.descripcion,
    required this.fondo,
    this.colorIcono = verdePrincipal,
  });
}

const List<Modulo> modulos = [
  Modulo(
    icono: Icons.manage_search_rounded,
    titulo: 'Productos',
    descripcion: 'Escanea o busca información de agroquímicos.',
    fondo: Color(0xFFDDEFF9),
  ),
  Modulo(
    icono: Icons.shield_rounded,
    titulo: 'Seguridad',
    descripcion: 'Aprende a prevenir riesgos antes, durante y después.',
    fondo: Color(0xFFDFF2E3),
  ),
  Modulo(
    icono: Icons.notification_important_rounded,
    titulo: '¿Qué hacer?',
    descripcion: 'Orientación clara ante una exposición.',
    fondo: Color(0xFFFFF1C2),
    colorIcono: rojoEmergencia,
  ),
  Modulo(
    icono: Icons.menu_book_rounded,
    titulo: 'Guías',
    descripcion: 'Recomendaciones prácticas y confiables.',
    fondo: Color(0xFFE6E8FA),
    colorIcono: Color(0xFF1F5FA8),
  ),
  Modulo(
    icono: Icons.edit_note_rounded,
    titulo: 'Mi campo',
    descripcion: 'Registra actividades e incidentes.',
    fondo: Color(0xFFFFEFD6),
  ),
];

class ContactoEmergencia {
  final IconData icono;
  final String nombre;
  final String numero;
  final Color color;

  const ContactoEmergencia(this.icono, this.nombre, this.numero, this.color);
}

// Verifica y ajusta estos números según tu región antes de publicar.
const List<ContactoEmergencia> contactos = [
  ContactoEmergencia(
      Icons.local_hospital_rounded, 'Emergencias médicas', '123', rojoEmergencia),
  ContactoEmergencia(
      Icons.fire_truck_rounded, 'Bomberos', '119', Color(0xFFE8710A)),
  ContactoEmergencia(
      Icons.pets_rounded, 'Atención veterinaria', '123', verdePrincipal),
  ContactoEmergencia(Icons.science_rounded,
      'Intoxicaciones / sustancias peligrosas', '018000916012', Color(0xFF7B2FA0)),
  ContactoEmergencia(
      Icons.volunteer_activism_rounded, 'Cruz Roja', '132', rojoEmergencia),
];

// ============================================================
// PANTALLA DE INICIO
// ============================================================
class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int paginaSeleccionada = 0;
  bool sinConexion = false; // demo del indicador offline

  void mostrarMensaje(String modulo) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$modulo: módulo en desarrollo.',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: verdePrincipal,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  // PANEL DE EMERGENCIA (SOS)
  Future<void> abrirEmergencia() async {
    HapticFeedback.heavyImpact();
    final destino = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _PanelEmergencia(),
    );
    if (!mounted) return;
    // Cuando el módulo ¿Qué hacer? esté implementado, se abrirá aquí.
    if (destino == 'que_hacer') abrirModulo('¿Qué hacer?');
  }

  // NAVEGACIÓN A MÓDULOS
  Future<void> abrirModulo(String titulo) async {
    Widget? pagina;
    switch (titulo) {
      case 'Guías':
        pagina = const GuiasPage();
        break;
      case 'Mi campo':
        pagina = const MiCampoPage();
        break;
    }

    if (pagina == null) {
      mostrarMensaje(titulo); // módulos aún en desarrollo
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => pagina!),
    );
    // Al volver, Inicio queda seleccionado
    if (mounted) setState(() => paginaSeleccionada = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F2),
      body: Stack(
        children: [
          // FOTOGRAFÍA DE LOS LLANOS
          Positioned.fill(
            child: Image.asset(
              'assets/images/fondo_llanos.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const ColoredBox(color: Color(0xFFEAF3E9)),
            ),
          ),

          // VELO BLANCO PARA LECTURA
          Positioned.fill(
            child: Container(color: blancoNeutro.withValues(alpha: 0.78)),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                children: [
                  _encabezado(),
                  _bienvenida(),
                  const SizedBox(height: 14),
                  _accesosRapidos(),
                  const SizedBox(height: 22),
                  _tituloModulos(),
                  const SizedBox(height: 14),
                  _gridModulos(),
                ],
              ),
            ),
          ),
        ],
      ),

      // BOTÓN SOS GRANDE Y ANIMADO
      floatingActionButton: _BotonSOS(onPressed: abrirEmergencia),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // NAVEGACIÓN INFERIOR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: paginaSeleccionada,
          type: BottomNavigationBarType.fixed,
          backgroundColor: blancoNeutro,
          selectedItemColor: verdePrincipal,
          unselectedItemColor: Colors.grey.shade600,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
          onTap: (index) {
            HapticFeedback.selectionClick();
            setState(() => paginaSeleccionada = index);
            if (index != 0) {
              abrirModulo(['Inicio', 'Productos', 'Guías', 'Mi campo'][index]);
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Inicio',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.science_outlined),
              activeIcon: Icon(Icons.science_rounded),
              label: 'Productos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book_rounded),
              label: 'Guías',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Mi campo',
            ),
          ],
        ),
      ),
    );
  }

  // ENCABEZADO: LOGOTIPO CENTRADO + NOTIFICACIONES
  Widget _encabezado() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // LOGOTIPO EN EL CENTRO
          Hero(
            tag: 'logo',
            child: Image.asset(
              'assets/images/logo_campo_alerta.png',
              width: 230,
              height: 120,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const _LogoRespaldo(),
            ),
          ),

          // NOTIFICACIONES (esquina superior derecha)
          Positioned(
            right: 0,
            top: 0,
            child: IconButton(
              onPressed: () {
                HapticFeedback.selectionClick();
                mostrarMensaje('Notificaciones');
              },
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.notifications_none_rounded,
                      color: verdePrincipal, size: 30),
                  Positioned(
                    right: 1,
                    top: 1,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: amarilloAlerta,
                        shape: BoxShape.circle,
                        border: Border.all(color: blancoNeutro, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // BIENVENIDA + ESTADO DE CONEXIÓN
  Widget _bienvenida() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const Text(
            '¡Bienvenido!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: verdePrincipal,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tu seguridad y la de tu campo son importantes.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.5, color: textoSecundario),
          ),
          const SizedBox(height: 14),

          // Estado: toca para alternar (demostración)
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => sinConexion = !sinConexion);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: sinConexion
                    ? const Color(0xFFFFF1C2)
                    : const Color(0xFFDFF3E5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: sinConexion ? amarilloAlerta : verdeSecundario,
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    sinConexion
                        ? Icons.wifi_off_rounded
                        : Icons.cloud_done_rounded,
                    color: verdePrincipal,
                    size: 24,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      sinConexion
                          ? 'Sin internet: la información clave sigue disponible.'
                          : 'Información disponible para consultar.',
                      style: const TextStyle(
                        color: verdePrincipal,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ACCESOS RÁPIDOS: ESCANEAR / ESCUCHAR / BUSCAR
  Widget _accesosRapidos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _chipAcceso(Icons.qr_code_scanner_rounded, 'Escanear'),
          const SizedBox(width: 10),
          _chipAcceso(Icons.mic_rounded, 'Hablar'),
          const SizedBox(width: 10),
          _chipAcceso(Icons.volume_up_rounded, 'Escuchar'),
        ],
      ),
    );
  }

  Widget _chipAcceso(IconData icono, String texto) {
    return Expanded(
      child: Material(
        color: blancoNeutro,
        borderRadius: BorderRadius.circular(16),
        elevation: 1.5,
        shadowColor: Colors.black26,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            HapticFeedback.lightImpact();
            mostrarMensaje(texto);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Column(
              children: [
                Icon(icono, color: verdePrincipal, size: 26),
                const SizedBox(height: 3),
                Text(
                  texto,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: verdePrincipal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tituloModulos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 24,
            decoration: BoxDecoration(
              color: amarilloAlerta,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Explora CAMPO ALERTA',
            style: TextStyle(
              color: verdePrincipal,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // GRID DE MÓDULOS (el espacio libre queda para el SOS)
  Widget _gridModulos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: modulos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.98,
        ),
        itemBuilder: (context, i) {
          final m = modulos[i];
          // Entrada escalonada
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: Duration(milliseconds: 450 + i * 110),
            curve: Curves.easeOutBack,
            builder: (context, v, child) => Opacity(
              opacity: v.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, (1 - v) * 28),
                child: child,
              ),
            ),
            child: TarjetaModulo(
              modulo: m,
              onTap: () => abrirModulo(m.titulo),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// TARJETA DE MÓDULO (con efecto de presión)
// ============================================================
class TarjetaModulo extends StatefulWidget {
  final Modulo modulo;
  final VoidCallback onTap;

  const TarjetaModulo({super.key, required this.modulo, required this.onTap});

  @override
  State<TarjetaModulo> createState() => _TarjetaModuloState();
}

class _TarjetaModuloState extends State<TarjetaModulo> {
  bool presionada = false;

  @override
  Widget build(BuildContext context) {
    final m = widget.modulo;
    return GestureDetector(
      onTapDown: (_) => setState(() => presionada = true),
      onTapCancel: () => setState(() => presionada = false),
      onTapUp: (_) {
        setState(() => presionada = false);
        HapticFeedback.lightImpact();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: presionada ? 0.94 : 1,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: m.fondo,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: blancoNeutro, width: 1.6),
            boxShadow: [
              BoxShadow(
                color: verdePrincipal.withValues(alpha: presionada ? 0.05 : 0.14),
                blurRadius: presionada ? 4 : 12,
                offset: Offset(0, presionada ? 1 : 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: blancoNeutro.withValues(alpha: 0.75),
                  shape: BoxShape.circle,
                ),
                child: Icon(m.icono, size: 36, color: m.colorIcono),
              ),
              const SizedBox(height: 9),
              Text(
                m.titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: verdePrincipal,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                m.descripcion,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: textoSecundario,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// BOTÓN SOS (más grande, con pulso y destellos amarillos)
// ============================================================
class _BotonSOS extends StatefulWidget {
  final VoidCallback onPressed;
  const _BotonSOS({required this.onPressed});

  @override
  State<_BotonSOS> createState() => _BotonSOSState();
}

class _BotonSOSState extends State<_BotonSOS>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double tamano = 92; // antes 56: ahora bastante más grande

    return SizedBox(
      width: tamano + 40,
      height: tamano + 40,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, child) {
          final t = _ctrl.value;
          return Stack(
            alignment: Alignment.center,
            children: [
              // Onda de pulso
              Container(
                width: tamano + 36 * t,
                height: tamano + 36 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: rojoEmergencia.withValues(alpha: 0.28 * (1 - t)),
                ),
              ),
              child!,
            ],
          );
        },
        child: GestureDetector(
          onTap: widget.onPressed,
          child: Container(
            width: tamano,
            height: tamano,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: rojoEmergencia,
              border: Border.all(color: blancoNeutro, width: 4),
              boxShadow: [
                BoxShadow(
                  color: rojoEmergencia.withValues(alpha: 0.5),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
                const BoxShadow(
                  color: amarilloAlerta,
                  blurRadius: 0,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.call_rounded, color: blancoNeutro, size: 30),
                Text(
                  'SOS',
                  style: TextStyle(
                    color: blancoNeutro,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PANEL DE EMERGENCIA
// ============================================================
class _PanelEmergencia extends StatelessWidget {
  const _PanelEmergencia();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: const BoxDecoration(
        color: blancoNeutro,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.emergency_rounded, color: rojoEmergencia, size: 30),
                SizedBox(width: 10),
                Text(
                  'Ayuda de emergencia',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: verdePrincipal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Mantén la calma. Toca un contacto para copiar el número.',
              style: TextStyle(color: textoSecundario, fontSize: 13),
            ),
            const SizedBox(height: 14),
            ...contactos.map((c) => _filaContacto(context, c)),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: amarilloAlerta,
                  foregroundColor: verdePrincipal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () => Navigator.pop(context, 'que_hacer'),
                icon: const Icon(Icons.health_and_safety_rounded),
                label: const Text(
                  'Ver qué hacer ante una exposición',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filaContacto(BuildContext context, ContactoEmergencia c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: c.color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            HapticFeedback.mediumImpact();
            Clipboard.setData(ClipboardData(text: c.numero));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${c.nombre}: ${c.numero} copiado'),
                backgroundColor: verdePrincipal,
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: c.color,
                  radius: 21,
                  child: Icon(c.icono, color: blancoNeutro, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    c.nombre,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Color(0xFF1E2B24),
                    ),
                  ),
                ),
                Text(
                  c.numero,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: c.color,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.copy_rounded, size: 18, color: c.color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// LOGO DE RESPALDO (si aún no está el PNG en assets)
// ============================================================
class _LogoRespaldo extends StatelessWidget {
  const _LogoRespaldo();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.eco_rounded, color: verdeSecundario, size: 44),
        Text(
          'CAMPO',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w900,
            color: verdePrincipal,
            height: 1,
          ),
        ),
        Text(
          'ALERTA',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w900,
            color: amarilloAlerta,
            height: 1,
          ),
        ),
      ],
    );
  }
}