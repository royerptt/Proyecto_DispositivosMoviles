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
