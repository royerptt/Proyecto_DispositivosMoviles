import 'package:flutter/material.dart';
import '../models/cliente.dart';

class DetalleCliente extends StatelessWidget {
  final Cliente cliente;

  const DetalleCliente({super.key, required this.cliente});

  Color _colorEstado(String estado) {
    switch (estado.toLowerCase()) {
      case 'activo':
        return Colors.green;
      case 'en cita':
        return Colors.amber.shade800;
      case 'inactivo':
        return Colors.grey.shade600;
      default:
        return Colors.green;
    }
  }

  String _imagenGenero(String genero) {
    return genero.toLowerCase() == 'hombre'
        ? 'assets/images/icon_hombre.jpg'
        : 'assets/images/icon_mujer.jpg';
  }

  @override
  Widget build(BuildContext context) {
    final colorEstado = _colorEstado(cliente.estado);

    return Scaffold(
      backgroundColor: Color(0xFFFAF6F2),
      appBar: AppBar(
        title: Text('Detalle del cliente'),
        backgroundColor: Color(0xFF7B2D3B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: Colors.white,
              child: ClipOval(
                child: Image.asset(
                  _imagenGenero(cliente.genero),
                  width: 104,
                  height: 104,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 12),
            Text(
              cliente.nombre,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7B2D3B),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Estado: ${cliente.estado}',
              style: TextStyle(
                color: colorEstado,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                ListTile(
                  leading: Icon(Icons.phone, color: Color(0xFF7B2D3B)),
                  title: Text('Teléfono'),
                  subtitle: Text(cliente.telefono),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.info_outline, color: Color(0xFF7B2D3B)),
                  title: Text('Último servicio'),
                  subtitle: Text(cliente.ultimoServicio),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.star_outline, color: Color(0xFF7B2D3B)),
                  title: Text('Categoría'),
                  subtitle: Text(cliente.categoria),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.person_outline, color: Color(0xFF7B2D3B)),
                  title: Text('Género'),
                  subtitle: Text(cliente.genero),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}