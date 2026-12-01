import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import '../models/cliente.dart';
import '../models/cita.dart';
import '../models/servicio.dart';
import '../models/models.dart' show EstadoCita, bs;
import '../data/repositorio.dart';
import '../theme/paleta.dart';
import 'agenda.dart';
import 'lista_clientes.dart';
import 'lista_servicios.dart';
import 'reportes.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  final AudioPlayer _reproductor = AudioPlayer();
  bool sonidoActivo = true;
  bool _audioIniciado = false;

  List<Cliente> clientes = [
    Cliente(
      nombre: 'Maria Perez',
      telefono: '7654321',
      categoria: 'Frecuente',
      estado: 'Activo',
      ultimoServicio: 'Corte',
      genero: 'Mujer',
    ),
    Cliente(
      nombre: 'Ahmed Yasno',
      telefono: '7111111',
      categoria: 'Regular',
      estado: 'Activo',
      ultimoServicio: 'Lavado',
      genero: 'Hombre',
    ),
    Cliente(
      nombre: 'Marge Simpson',
      telefono: '7222222',
      categoria: 'Frecuente',
      estado: 'En cita',
      ultimoServicio: 'Peinado',
      genero: 'Mujer',
    ),
    Cliente(
      nombre: 'Steve Rogers',
      telefono: '73335555',
      categoria: 'Regular',
      estado: 'Activo',
      ultimoServicio: 'Tinte básico',
      genero: 'Hombre',
    ),
    Cliente(
      nombre: 'Ana Sanchez',
      telefono: '7123456',
      categoria: 'Nuevo',
      estado: 'Inactivo',
      ultimoServicio: 'Manicure express',
      genero: 'Mujer',
    ),
  ];

  List<Cita> citas = [
    Cita(
      cliente: 'Maria Perez',
      servicio: 'Corte',
      fecha: '30/11/2026',
      hora: '10:00',
      estado: 'Pendiente',
    ),
    Cita(
      cliente: 'Ahmed Yasno',
      servicio: 'Lavado',
      fecha: '30/11/2026',
      hora: '11:30',
      estado: 'Atendido',
    ),
    Cita(
      cliente: 'Marge Simpson',
      servicio: 'Peinado',
      fecha: '1/12/2026',
      hora: '15:00',
      estado: 'Pendiente',
    ),
    Cita(
      cliente: 'Steve Rogers',
      servicio: 'Tinte básico',
      fecha: '2/12/2026',
      hora: '16:30',
      estado: 'Cancelado',
    ),
  ];

  List<Servicio> servicios = [
    Servicio(
      nombre: 'Corte',
      descripcion: 'Corte de cabello clásico y de estilo',
      precio: 80,
      colorFondo: Color(0xFFFDE8EC),
    ),
    Servicio(
      nombre: 'Lavado',
      descripcion: 'Limpieza y cuidado del cabello',
      precio: 70,
      colorFondo: Color(0xFFFFF5CC),
    ),
    Servicio(
      nombre: 'Peinado',
      descripcion: 'Estilizado y acabado profesional',
      precio: 90,
      colorFondo: Color(0xFFE5F4E8),
    ),
    Servicio(
      nombre: 'Tinte básico',
      descripcion: 'Aplicación de tinte de un solo tono',
      precio: 110,
      colorFondo: Color(0xFFECE7F8),
    ),
    Servicio(
      nombre: 'Manicure express',
      descripcion: 'Cuidado básico de uñas, limado y esmalte',
      precio: 50,
      colorFondo: Color(0xFFE3F2FD),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _iniciarSonidoFondo();
  }

  Future<void> _iniciarSonidoFondo() async {
    try {
      await _reproductor.setReleaseMode(ReleaseMode.loop);
      await _reproductor.setVolume(0.5);
      if (sonidoActivo) {
        await _reproductor.play(AssetSource('sounds/fondo.mp3'));
        _audioIniciado = true;
      }
    } catch (e) {
      debugPrint('Error al cargar el audio: $e');
    }
  }

  Future<void> _alternarSonido() async {
    setState(() {
      sonidoActivo = !sonidoActivo;
    });

    try {
      if (sonidoActivo) {
        if (_audioIniciado) {
          await _reproductor.resume();
        } else {
          await _reproductor.play(AssetSource('sounds/fondo.mp3'));
          _audioIniciado = true;
        }
      } else {
        await _reproductor.pause();
      }
    } catch (e) {
      debugPrint('Error al alternar el audio: $e');
    }
  }

  @override
  void dispose() {
    _reproductor.dispose();
    super.dispose();
  }

  String _horaFormateada(DateTime ahora) {
    final hora = ahora.hour.toString().padLeft(2, '0');
    final minuto = ahora.minute.toString().padLeft(2, '0');
    return '$hora:$minuto';
  }

  String _saludoActual(int hora) {
    if (hora < 12) return '¡Buenos días!';
    if (hora < 19) return '¡Buenas tardes!';
    return '¡Buenas noches!';
  }

  String _fechaFormateada(DateTime ahora) {
    final dia = ahora.day.toString().padLeft(2, '0');
    final mes = ahora.month.toString().padLeft(2, '0');
    final anio = ahora.year.toString();
    return '$dia/$mes/$anio';
  }

  String _textoEstado(EstadoCita estado) => switch (estado) {
    EstadoCita.pendiente => 'Pendiente',
    EstadoCita.atendida => 'Atendida',
    EstadoCita.cancelada => 'Cancelada',
  };

  Future<void> _abrirPantalla(Widget pantalla) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla));
    if (mounted) setState(() {});
  }

  Widget _tarjetaMetrica({
    required Color colorFondo,
    required Widget icono,
    required String valor,
    required String etiqueta,
  }) {
    return Container(
      color: colorFondo,
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icono,
          SizedBox(height: 6),
          Text(
            valor,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 4),
          Text(
            etiqueta,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              color: const Color.fromARGB(221, 3, 1, 27),
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonMenu({
    required IconData icono,
    required String texto,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF7B2D3B),
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icono, size: 22),
        label: Text(
          texto,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ahora = DateTime.now();

    return Scaffold(
      backgroundColor: Paleta.fondo,
      appBar: AppBar(
        backgroundColor: Paleta.vino,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        toolbarHeight: 124,
        titleSpacing: 8,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/portada.jpeg',
                width: 88,
                height: 104,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 88,
                    height: 104,
                    color: Colors.white.withValues(alpha: 0.15),
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.white,
                      size: 32,
                    ),
                  );
                },
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  Text(
                    'Beauty & Barber - Centro de Belleza',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                      color: const Color.fromARGB(255, 255, 222, 130),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Módulo Intermedio - ABC',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 6),
            InkWell(
              onTap: _alternarSonido,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 64,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(
                    255,
                    211,
                    191,
                    191,
                  ).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  sonidoActivo ? Icons.volume_up : Icons.volume_off,
                  color: sonidoActivo
                      ? const Color.fromARGB(255, 240, 148, 29)
                      : Colors.white70,
                  size: 30,
                ),
              ),
            ),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: repo,
        builder: (context, _) {
          final citasHoy = repo.citasDelDia(ahora);
          final pendientesHoy = citasHoy
              .where((c) => c.estado == EstadoCita.pendiente)
              .length;
          final atendidasHoy = citasHoy
              .where((c) => c.estado == EstadoCita.atendida)
              .length;
          final reporteSemana = repo.reporte(7);
          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            ahora.hour >= 19 || ahora.hour < 6
                                ? Icons.nightlight_round
                                : Icons.wb_sunny,
                            color: Color.fromARGB(221, 255, 219, 13),
                            size: 26,
                          ),
                          SizedBox(width: 8),
                          Text(
                            _saludoActual(ahora.hour),
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.italic,
                              color: Colors.amber.shade600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Hoy es ${_fechaFormateada(ahora)} a las ${_horaFormateada(ahora)}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontStyle: FontStyle.italic,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: _tarjetaMetrica(
                        colorFondo: Paleta.menta,
                        icono: Icon(
                          Icons.group,
                          size: 30,
                          color: Color.fromARGB(255, 0, 105, 105),
                        ),
                        valor: '${clientes.length}',
                        etiqueta: 'Clientes registrados',
                      ),
                    ),
                    Expanded(
                      child: _tarjetaMetrica(
                        colorFondo: Paleta.amarillo,
                        icono: Icon(
                          Icons.content_cut,
                          size: 30,
                          color: Color.fromARGB(255, 25, 42, 86),
                        ),
                        valor: '${servicios.length}',
                        etiqueta: 'Servicios básicos',
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: _tarjetaMetrica(
                        colorFondo: Color.fromARGB(255, 215, 243, 240),
                        icono: Icon(
                          Icons.calendar_today,
                          size: 30,
                          color: Color.fromARGB(255, 150, 20, 80),
                        ),
                        valor: '${citasHoy.length}',
                        etiqueta: 'Citas de hoy',
                      ),
                    ),
                    Expanded(
                      child: _tarjetaMetrica(
                        colorFondo: Paleta.rosa,
                        icono: Icon(
                          Icons.check,
                          size: 32,
                          color: Color.fromARGB(255, 74, 20, 140),
                        ),
                        valor: '$atendidasHoy',
                        etiqueta: 'Citas atendidas hoy',
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Paleta.borde),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: Paleta.vino,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Agenda de hoy · $pendientesHoy pendientes',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Paleta.vino,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (citasHoy.isEmpty)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 14),
                                child: Text(
                                  'No hay citas programadas para hoy.',
                                ),
                              )
                            else
                              ...citasHoy.take(3).map((cita) {
                                final cliente = repo.clienteDe(cita.clienteId);
                                final servicio = repo.servicioDe(
                                  cita.servicioId,
                                );
                                final colorEstado = Paleta.colorEstado(
                                  cita.estado,
                                );
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  leading: Text(
                                    '${cita.fecha.hour.toString().padLeft(2, '0')}:'
                                    '${cita.fecha.minute.toString().padLeft(2, '0')}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Paleta.vino,
                                    ),
                                  ),
                                  title: Text(cliente.nombre),
                                  subtitle: Text(servicio.nombre),
                                  trailing: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: colorEstado.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      _textoEstado(cita.estado),
                                      style: TextStyle(
                                        color: colorEstado,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () =>
                                    _abrirPantalla(const AgendaPantalla()),
                                icon: const Icon(Icons.open_in_new),
                                label: const Text('Abrir agenda'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Paleta.amarillo,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.bar_chart,
                              color: Paleta.vino,
                              size: 30,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Reportes de los últimos 7 días',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Paleta.vino,
                                    ),
                                  ),
                                  Text(
                                    '${reporteSemana.citasAtendidas} citas atendidas · '
                                    '${bs(reporteSemana.ingresos)} estimados',
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Abrir reportes',
                              onPressed: () =>
                                  _abrirPantalla(const ReportesPantalla()),
                              icon: const Icon(Icons.arrow_forward),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                  child: Column(
                    children: [
                      _botonMenu(
                        icono: Icons.group,
                        texto: 'Ver Lista de Clientes',
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ListaClientes(
                                clientes: clientes,
                                citas: citas,
                              ),
                            ),
                          );
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 12),
                      _botonMenu(
                        icono: Icons.content_cut,
                        texto: 'Servicios de Belleza Básicos',
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ListaServicios(servicios: servicios),
                            ),
                          );
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
