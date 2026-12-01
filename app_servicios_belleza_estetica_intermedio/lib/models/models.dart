enum EstadoCita { pendiente, atendida, cancelada }

class Servicio {
  final int id;
  final String nombre;
  final String categoria;
  final double precio;
  final int duracionMin;
  const Servicio(
    this.id,
    this.nombre,
    this.categoria,
    this.precio,
    this.duracionMin,
  );
}

class Cliente {
  final int id;
  final String nombre;
  final String telefono;
  const Cliente(this.id, this.nombre, this.telefono);
}

class Producto {
  final int id;
  final String nombre;
  final double precio;
  const Producto(this.id, this.nombre, this.precio);
}

class Cita {
  final int id;
  int clienteId;
  int servicioId;
  DateTime fecha; // incluye la hora
  EstadoCita estado;
  List<int> productoIds; // productos vendidos junto con la cita

  Cita({
    required this.id,
    required this.clienteId,
    required this.servicioId,
    required this.fecha,
    this.estado = EstadoCita.pendiente,
    List<int>? productoIds,
  }) : productoIds = productoIds ?? [];
}

/// Fila de un ranking (servicio, cliente, producto u horario).
class ItemRanking {
  final String nombre;
  int cantidad = 0;
  double monto = 0;
  ItemRanking(this.nombre);
}

/// Resultado completo de los reportes para un periodo.
class Reporte {
  final int dias;
  final int citasAtendidas;
  final int citasAnterior;
  final double ingresos;
  final double ingresosAnterior;
  final int clientesFrecuentes;
  final int totalClientes;
  final int canceladas;
  final List<ItemRanking> topServicios;
  final List<ItemRanking> topClientes;
  final List<ItemRanking> topProductos;
  final List<ItemRanking> horarios;
  final Map<String, int> porCategoria;
  final List<int> serie;
  final List<String> etiquetasSerie;
  final List<String> insights;

  Reporte({
    required this.dias,
    required this.citasAtendidas,
    required this.citasAnterior,
    required this.ingresos,
    required this.ingresosAnterior,
    required this.clientesFrecuentes,
    required this.totalClientes,
    required this.canceladas,
    required this.topServicios,
    required this.topClientes,
    required this.topProductos,
    required this.horarios,
    required this.porCategoria,
    required this.serie,
    required this.etiquetasSerie,
    required this.insights,
  });
}

// ---------- Utilidades de formato ----------
String horaTexto(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

String fechaTexto(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

String bs(double v) => 'Bs ${v.toStringAsFixed(0)}';

/// Variación porcentual; devuelve null si el periodo anterior no tiene datos.
double? variacion(num actual, num anterior) =>
    anterior == 0 ? null : (actual - anterior) / anterior * 100;
