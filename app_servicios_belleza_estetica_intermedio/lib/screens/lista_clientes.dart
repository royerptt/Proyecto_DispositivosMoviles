import 'package:flutter/material.dart';
import '../models/cliente.dart';

class ListaClientes extends StatelessWidget {
  final List<Cliente> clientes;

  const ListaClientes({
    super.key,
    required this.clientes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de clientes'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: clientes.isEmpty
          ? Center(
              child: Text('No hay clientes registrados'),
            )
          : ListView.builder(
              itemCount: clientes.length,
              itemBuilder: (context, index) {
                final cliente = clientes[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(
                      Icons.person,
                      size: 35,
                      color: Colors.pink,
                    ),
                    title: Text(cliente.nombre),
                    subtitle: Text(
                      'Teléfono: ${cliente.telefono}\n'
                      'Categoría: ${cliente.categoria}',
                    ),
                    trailing: Icon(
                      Icons.favorite,
                      color: obtenerColor(cliente.categoria),
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }

  Color obtenerColor(String categoria) {
    switch (categoria) {
      case 'Frecuente':
        return Colors.red;
      case 'Nuevo':
        return Colors.blue;
      default:
        return Colors.pink;
    }
  }
}
