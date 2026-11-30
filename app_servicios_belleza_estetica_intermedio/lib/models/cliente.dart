class Cliente {
  String nombre;
  String telefono;
  String categoria;
  String estado;
  String ultimoServicio;
  String genero;

  Cliente({
    required this.nombre,
    required this.telefono,
    required this.categoria,
    this.estado = 'Activo',
    this.ultimoServicio = 'Sin servicio',
    this.genero = 'Mujer',
  });
}