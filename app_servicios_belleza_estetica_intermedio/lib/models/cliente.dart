class Cliente {
  final int id;
  final String nombre;
  final String telefono;
  String categoria;
  String estado;
  String ultimoServicio;
  String genero;

  Cliente(
    this.id,
    this.nombre,
    this.telefono, {
    this.categoria = 'Regular',
    this.estado = 'Activo',
    this.ultimoServicio = 'Sin servicio',
    this.genero = 'Mujer',
  });
}