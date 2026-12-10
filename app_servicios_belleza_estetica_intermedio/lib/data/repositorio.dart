import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color;

import '../models/cita.dart';
import '../models/cliente.dart';
import '../models/formato.dart';
import '../models/reporte.dart';
import '../models/servicio.dart';

/// Instancia única compartida por toda la app (datos en memoria).
final repo = Repositorio();

class Repositorio extends ChangeNotifier {
  // DATOS BASE de prueba al iniciar la app
  //Servicios
  final List<Servicio> servicios = [
    Servicio(
      1,
      'Corte de cabello',
      'Cabello',
      60,
      45,
      descripcion: 'Corte clásico y de estilo',
      colorFondo: Color(0xFFFDE8EC),
    ),
    Servicio(
      2,
      'Peinado',
      'Cabello',
      80,
      40,
      descripcion: 'Estilizado y acabado profesional',
      colorFondo: Color(0xFFE5F4E8),
    ),
    Servicio(
      3,
      'Tinte',
      'Cabello',
      200,
      120,
      descripcion: 'Aplicación de tinte de un solo tono',
      colorFondo: Color(0xFFECE7F8),
    ),
    Servicio(
      4,
      'Manicure',
      'Uñas',
      50,
      40,
      descripcion: 'Cuidado básico de uñas',
      colorFondo: Color(0xFFE3F2FD),
    ),
    Servicio(
      5,
      'Pedicure',
      'Uñas',
      70,
      50,
      descripcion: 'Cuidado y arreglo de pies',
      colorFondo: Color(0xFFFFF5CC),
    ),
    Servicio(
      6,
      'Limpieza facial',
      'Rostro',
      120,
      60,
      descripcion: 'Limpieza y cuidado facial',
      colorFondo: Color(0xFFE3F2FD),
    ),
    Servicio(
      7,
      'Maquillaje',
      'Maquillaje',
      150,
      60,
      descripcion: 'Maquillaje para ocasión especial',
      colorFondo: Color(0xFFFDE8EC),
    ),
    Servicio(
      8,
      'Masaje relajante',
      'Cuerpo',
      180,
      60,
      descripcion: 'Masaje corporal relajante',
      colorFondo: Color(0xFFE5F4E8),
    ),
    Servicio(
      9,
      'Depilación',
      'Cuerpo',
      90,
      30,
      descripcion: 'Servicio de depilación',
      colorFondo: Color(0xFFFFF5CC),
    ),
  ];
  //Clientes
  final List<Cliente> clientes = [
    Cliente(1, 'María Quispe', '70011111'),
    Cliente(2, 'Lucía Mamani', '70022222'),
    Cliente(3, 'Carla Flores', '70033333'),
    Cliente(4, 'Ana Condori', '70044444'),
    Cliente(5, 'Sofía Rojas', '70055555'),
    Cliente(6, 'Valeria Choque', '70066666'),
    Cliente(7, 'Daniela Vargas', '70077777'),
    Cliente(8, 'Paola Gutiérrez', '70088888'),
    Cliente(9, 'Elena Ruiz', '70099999'),
    Cliente(10, 'Karen Salazar', '70010101'),
    Cliente(11, 'Rosa Apaza', '70020202'),
    Cliente(12, 'Jimena Torrez', '70030303'),
  ];
  static DateTime _fechaCitaDemostracion(int diasAtras, int hora) {
    final hoy = DateTime.now();
    return DateTime(hoy.year, hoy.month, hoy.day - diasAtras, hora);
  }

  /// Bloques de 2 horas para el reporte de horarios de mayor demanda.
  static const _inicioBloques = [9, 11, 13, 15, 17];

  // Citas de prueba usando los clientes y servicios definidos arriba.
  final List<Cita> citas = [
    Cita(
      id: 1,
      clienteId: 1,
      servicioId: 1,
      fecha: _fechaCitaDemostracion(6, 9),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 2,
      clienteId: 2,
      servicioId: 4,
      fecha: _fechaCitaDemostracion(6, 11),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 3,
      clienteId: 3,
      servicioId: 6,
      fecha: _fechaCitaDemostracion(5, 10),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 4,
      clienteId: 4,
      servicioId: 2,
      fecha: _fechaCitaDemostracion(4, 9),
      estado: EstadoCita.cancelada,
    ),
    Cita(
      id: 5,
      clienteId: 5,
      servicioId: 3,
      fecha: _fechaCitaDemostracion(3, 9),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 6,
      clienteId: 6,
      servicioId: 8,
      fecha: _fechaCitaDemostracion(3, 12),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 7,
      clienteId: 7,
      servicioId: 5,
      fecha: _fechaCitaDemostracion(2, 14),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 8,
      clienteId: 8,
      servicioId: 7,
      fecha: _fechaCitaDemostracion(1, 10),
      estado: EstadoCita.atendida,
    ),
    Cita(
      id: 9,
      clienteId: 9,
      servicioId: 4,
      fecha: _fechaCitaDemostracion(0, 9),
      estado: EstadoCita.pendiente,
    ),
    Cita(
      id: 10,
      clienteId: 10,
      servicioId: 1,
      fecha: _fechaCitaDemostracion(0, 11),
      estado: EstadoCita.atendida,
    ),
  ];
  int _nextId = 1;

  Repositorio() {
    _nextId = citas.length + 1;
  }

  // ====================== BÚSQUEDAS ======================
  Servicio servicioDe(int id) => servicios.firstWhere((s) => s.id == id);
  Cliente clienteDe(int id) => clientes.firstWhere((c) => c.id == id);
  DateTime _dia(DateTime d) => DateTime(d.year, d.month, d.day);

  void agregarCliente({
    required String nombre,
    required String telefono,
    required String categoria,
    required String estado,
    required String ultimoServicio,
    required String genero,
  }) {
    final id = clientes.fold<int>(0, (maxId, c) => max(maxId, c.id)) + 1;
    clientes.add(
      Cliente(
        id,
        nombre,
        telefono,
        categoria: categoria,
        estado: estado,
        ultimoServicio: ultimoServicio,
        genero: genero,
      ),
    );
    notifyListeners();
  }

  bool eliminarCliente(Cliente cliente) {
    if (citas.any((c) => c.clienteId == cliente.id)) return false;
    clientes.remove(cliente);
    notifyListeners();
    return true;
  }

  void agregarServicio({
    required String nombre,
    required String descripcion,
    required String categoria,
    required double precio,
    required int duracionMin,
    required Color colorFondo,
  }) {
    final id = servicios.fold<int>(0, (maxId, s) => max(maxId, s.id)) + 1;
    servicios.add(
      Servicio(
        id,
        nombre,
        categoria,
        precio,
        duracionMin,
        descripcion: descripcion,
        colorFondo: colorFondo,
      ),
    );
    notifyListeners();
  }

  double montoCita(Cita c) {
    double total = servicioDe(c.servicioId).precio;
    return total;
  }

  List<Cita> citasDelDia(DateTime dia) {
    final lista = citas.where((c) => _dia(c.fecha) == _dia(dia)).toList();
    lista.sort((a, b) => a.fecha.compareTo(b.fecha));
    return lista;
  }

  // ====================== OPERACIONES SOBRE CITAS ======================
  /// Devuelve la cita que choca con el horario, o null si está libre.
  Cita? buscarConflicto(DateTime inicio, int servicioId, {Cita? ignorar}) {
    final fin = inicio.add(
      Duration(minutes: servicioDe(servicioId).duracionMin),
    );
    for (final c in citas) {
      if (c == ignorar || c.estado == EstadoCita.cancelada) continue;
      final cFin = c.fecha.add(
        Duration(minutes: servicioDe(c.servicioId).duracionMin),
      );
      // Dos intervalos se solapan si cada uno empieza antes de que termine el otro
      if (inicio.isBefore(cFin) && c.fecha.isBefore(fin)) return c;
    }
    return null;
  }

  /// Devuelve un mensaje de error, o null si se guardó correctamente.
  String? agregarCita(
    int clienteId,
    int servicioId,
    DateTime fecha,
    List<int> prods, {
    EstadoCita estado = EstadoCita.pendiente,
  }) {
    final choque = estado == EstadoCita.cancelada
        ? null
        : buscarConflicto(fecha, servicioId);
    if (choque != null) {
      return 'Horario ocupado: ${clienteDe(choque.clienteId).nombre} tiene '
          '${servicioDe(choque.servicioId).nombre} a las ${horaTexto(choque.fecha)}.';
    }
    citas.add(
      Cita(
        id: _nextId++,
        clienteId: clienteId,
        servicioId: servicioId,
        fecha: fecha,
        estado: estado,
        productoIds: List.of(prods),
      ),
    );
    notifyListeners();
    return null;
  }

  /// Cambia el estado. Devuelve false si reactivar la cita provoca un choque.
  bool cambiarEstado(Cita c, EstadoCita nuevo) {
    if (nuevo != EstadoCita.cancelada &&
        buscarConflicto(c.fecha, c.servicioId, ignorar: c) != null) {
      return false;
    }
    c.estado = nuevo;
    notifyListeners(); // <-- aquí se actualizan los reportes automáticamente
    return true;
  }

  void eliminarCita(Cita c) {
    citas.remove(c);
    notifyListeners();
  }

  // ====================== REPORTES ======================
  Reporte reporte(int dias) {
    final hoy = _dia(DateTime.now());
    final desde = hoy.subtract(Duration(days: dias - 1));
    final hasta = hoy.add(const Duration(days: 1));
    final desdeAnt = desde.subtract(Duration(days: dias));

    final delPeriodo = <Cita>[];
    final atendidas = <Cita>[];
    final anteriores = <Cita>[];
    int canceladas = 0;

    for (final cita in citas) {
      final estaEnPeriodo =
          !cita.fecha.isBefore(desde) && cita.fecha.isBefore(hasta);
      final estaEnPeriodoAnterior =
          !cita.fecha.isBefore(desdeAnt) && cita.fecha.isBefore(desde);

      if (estaEnPeriodo) {
        delPeriodo.add(cita);
        if (cita.estado == EstadoCita.atendida) {
          atendidas.add(cita);
        }
        if (cita.estado == EstadoCita.cancelada) {
          canceladas++;
        }
      }

      if (estaEnPeriodoAnterior && cita.estado == EstadoCita.atendida) {
        anteriores.add(cita);
      }
    }

    double ingresosAnt = 0;
    for (final c in anteriores) {
      ingresosAnt += montoCita(c);
    }

    // Serie del gráfico: por día si son 7 días, por semana si son más
    final tamBloque = dias == 7 ? 1 : 7;
    final nBloques = dias == 7 ? 7 : (dias / 7).ceil();
    final serie = List<int>.filled(nBloques, 0);
    const letras = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
    final etiquetas = <String>[];
    for (int i = 0; i < nBloques; i++) {
      if (dias == 7) {
        final fecha = desde.add(Duration(days: i));
        etiquetas.add(letras[fecha.weekday - 1]);
      } else {
        etiquetas.add('Sem ${i + 1}');
      }
    }

    final porServicio = <int, ItemRanking>{};
    final porCliente = <int, ItemRanking>{};
    final porProducto = <int, ItemRanking>{};
    final porCategoria = <String, int>{};
    final horarios = <ItemRanking>[];
    for (final hora in _inicioBloques) {
      final inicio = hora.toString().padLeft(2, '0');
      final fin = (hora + 2).toString().padLeft(2, '0');
      horarios.add(ItemRanking('$inicio:00 - $fin:00'));
    }
    double ingresos = 0;

    for (final c in atendidas) {
      final s = servicioDe(c.servicioId);
      final cl = clienteDe(c.clienteId);

      var itemS = porServicio[s.id];
      if (itemS == null) {
        itemS = ItemRanking(s.nombre);
        porServicio[s.id] = itemS;
      }
      itemS.cantidad++;
      itemS.monto += s.precio;

      var itemC = porCliente[cl.id];
      if (itemC == null) {
        itemC = ItemRanking(cl.nombre);
        porCliente[cl.id] = itemC;
      }
      itemC.cantidad++;
      itemC.monto += s.precio;

      ingresos += s.precio;
        final cantidadCategoria = porCategoria[s.categoria] ?? 0;
        porCategoria[s.categoria] = cantidadCategoria + 1;

        final indiceSerie = (_dia(c.fecha).difference(desde).inDays ~/ tamBloque)
          .clamp(0, nBloques - 1)
          .toInt();
        serie[indiceSerie]++;

      final bloque = ((c.fecha.hour - 9) ~/ 2)
          .clamp(0, _inicioBloques.length - 1)
          .toInt();
      horarios[bloque].cantidad++;
    }

    int ordenar(ItemRanking a, ItemRanking b) {
      final porCant = b.cantidad.compareTo(a.cantidad);
      return porCant != 0 ? porCant : b.monto.compareTo(a.monto);
    }

    final topServicios = porServicio.values.toList();
    final topClientes = porCliente.values.toList();
    final topProductos = porProducto.values.toList();
    final horariosOrd = List<ItemRanking>.of(horarios);
    topServicios.sort(ordenar);
    topClientes.sort(ordenar);
    topProductos.sort(ordenar);
    horariosOrd.sort(ordenar);

    // Cliente frecuente: visitas >= promedio del periodo (y al menos 2)
    double promedio = 0;
    if (clientes.isNotEmpty) {
      promedio = atendidas.length / clientes.length;
    }
    int frecuentes = 0;
    for (final cliente in porCliente.values) {
      if (cliente.cantidad >= promedio && cliente.cantidad >= 2) {
        frecuentes++;
      }
    }

    final categoriasOrdenadas = porCategoria.entries.toList();
    categoriasOrdenadas.sort((a, b) => b.value.compareTo(a.value));
    final catOrdenada = <String, int>{};
    for (final categoria in categoriasOrdenadas) {
      catOrdenada[categoria.key] = categoria.value;
    }

    return Reporte(
      dias: dias,
      citasAtendidas: atendidas.length,
      citasAnterior: anteriores.length,
      ingresos: ingresos,
      ingresosAnterior: ingresosAnt,
      clientesFrecuentes: frecuentes,
      totalClientes: clientes.length,
      canceladas: canceladas,
      topServicios: topServicios,
      topClientes: topClientes,
      topProductos: topProductos,
      horarios: horariosOrd,
      porCategoria: catOrdenada,
      serie: serie,
      etiquetasSerie: etiquetas,
      insights: _insights(
        atendidas.length,
        delPeriodo.length,
        canceladas,
        frecuentes,
        topServicios,
        topProductos,
        horariosOrd,
        variacion(atendidas.length, anteriores.length),
      ),
    );
  }

  // ---------- Recomendaciones automáticas ----------
  List<String> _insights(
    int atendidas,
    int totalPeriodo,
    int canceladas,
    int frecuentes,
    List<ItemRanking> servicios,
    List<ItemRanking> productos,
    List<ItemRanking> horarios,
    double? varCitas,
  ) {
    if (atendidas == 0) {
      return [
        'Aún no hay citas atendidas en este periodo. Marca citas como atendidas en la Agenda para generar reportes.',
      ];
    }
    String pct(num a, num b) => (a / b * 100).toStringAsFixed(1);
    final res = <String>[];

    res.add(
      'Refuerza el personal entre ${horarios.first.nombre}: concentra el '
      '${pct(horarios.first.cantidad, atendidas)} % de la demanda.',
    );

    if (horarios.last.cantidad < horarios.first.cantidad) {
      res.add(
        'Ofrece promociones entre ${horarios.last.nombre}, tu horario más tranquilo '
        '(${pct(horarios.last.cantidad, atendidas)} %).',
      );
    }

    if (servicios.length > 1) {
      final ultimo = servicios.last;
      res.add(
        'Promociona ${ultimo.nombre}: solo representa el ${pct(ultimo.cantidad, atendidas)} % '
        'de las citas. Un combo podría hacerlo crecer.',
      );
    }

    res.add(
      'Incentiva la reagenda de tus $frecuentes clientes frecuentes '
      '(${pct(frecuentes, clientes.length)} % del total de clientes).',
    );

    if (productos.isNotEmpty) {
      res.add(
        'Ofrece ${productos.first.nombre} al terminar cada servicio: es tu producto más solicitado '
        '(${productos.first.cantidad} unidades).',
      );
    }

    if (totalPeriodo > 0 && canceladas / totalPeriodo > 0.15) {
      res.add(
        'La tasa de cancelación es ${pct(canceladas, totalPeriodo)} %. '
        'Envía recordatorios un día antes de la cita.',
      );
    }

    if (varCitas != null) {
      res.add(
        varCitas >= 0
            ? 'La demanda subió ${varCitas.toStringAsFixed(1)} % frente al periodo anterior. Mantén la disponibilidad.'
            : 'La demanda bajó ${varCitas.abs().toStringAsFixed(1)} % frente al periodo anterior. Considera una campaña.',
      );
    }
    return res;
  }
}
