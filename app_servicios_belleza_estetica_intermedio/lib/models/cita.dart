enum EstadoCita { pendiente, atendida, cancelada }

class Cita {
  final int id;
  int clienteId;
  int servicioId;
  DateTime fecha;
  EstadoCita estado;
  List<int> productoIds;

  Cita({
    required this.id,
    required this.clienteId,
    required this.servicioId,
    required this.fecha,
    this.estado = EstadoCita.pendiente,
    List<int>? productoIds,
  }) : productoIds = productoIds ?? [];
}