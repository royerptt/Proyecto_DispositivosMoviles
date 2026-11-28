class Cita {
  String cliente;
  String servicio;
  String fecha;
  String hora;
  String estado;

  Cita({
    required this.cliente,
    required this.servicio,
    required this.fecha,
    required this.hora,
    this.estado = 'Pendiente',
  });
}
