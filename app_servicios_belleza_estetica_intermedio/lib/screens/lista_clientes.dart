import 'package:flutter/material.dart';

import '../models/cliente.dart';
import '../models/cita.dart';
import 'detalle_cliente.dart';
import 'formulario_cliente.dart';

class ListaClientes extends StatefulWidget {
  final List<Cliente> clientes;
  final List<Cita> citas;

  const ListaClientes({
    super.key,
    required this.clientes,
    this.citas = const [],
  });

  @override
  State<ListaClientes> createState() => _ListaClientesState();
}

class _ListaClientesState extends State<ListaClientes> {
  final TextEditingController busquedaController = TextEditingController();
  String textoBusqueda = '';

  @override
  void dispose() {
    busquedaController.dispose();
    super.dispose();
  }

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

  void _mostrarDetalle(Cliente cliente) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalleCliente(cliente: cliente),
      ),
    );
  }

  bool _tieneCitasPendientesORegistradas(Cliente cliente) {
    return widget.citas.any(
      (cita) =>
          cita.cliente.trim().toLowerCase() ==
              cliente.nombre.trim().toLowerCase() &&
          (cita.estado.toLowerCase() == 'pendiente' ||
              cita.estado.toLowerCase() == 'registrada' ||
              cita.estado.toLowerCase() == 'registrado'),
    );
  }

  void _intentarEliminarCliente(Cliente cliente) {
    if (_tieneCitasPendientesORegistradas(cliente)) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('No se puede eliminar'),
          content: Text(
            'El cliente "${cliente.nombre}" tiene citas registradas o pendientes.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Aceptar',
                style: TextStyle(color: Color(0xFF7B2D3B)),
              ),
            ),
          ],
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Eliminar cliente'),
        content: Text('¿Deseas eliminar a "${cliente.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                widget.clientes.remove(cliente);
              });
              Navigator.pop(context);
            },
            child: Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final clientesFiltrados = widget.clientes.where((c) {
      final q = textoBusqueda.toLowerCase();
      return c.nombre.toLowerCase().contains(q) ||
          c.telefono.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: Color(0xFFFAF6F2),
      appBar: AppBar(
        backgroundColor: Color(0xFF7B2D3B),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        titleSpacing: 8,
        title: Row(
          children: [
            TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back, color: Colors.white, size: 18),
              label: Text(
                'Inicio',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            Expanded(
              child: Text(
                'Clientes Registrados',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(width: 68),
          ],
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: busquedaController,
              onChanged: (valor) {
                setState(() {
                  textoBusqueda = valor.trim();
                });
              },
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.blueGrey),
                hintText: 'Buscar por nombre o teléfono...',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.brown.shade300,
                    width: 1.5,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFF7B2D3B),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.white,
              child: clientesFiltrados.isEmpty
                  ? Center(
                      child: Text(
                        widget.clientes.isEmpty
                            ? 'No hay clientes registrados'
                            : 'No se encontraron coincidencias',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      itemCount: clientesFiltrados.length,
                      itemBuilder: (context, index) {
                        final cliente = clientesFiltrados[index];
                        final colorEstado = _colorEstado(cliente.estado);

                        return Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 30,
                                    child: ClipOval(
                                      child: Image.asset(
                                        _imagenGenero(cliente.genero),
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                cliente.nombre,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                ),
                                                overflow:
                                                    TextOverflow.ellipsis,
                                              ),
                                            ),

                                            IconButton(
                                              tooltip: 'Eliminar cliente',
                                              constraints: BoxConstraints(
                                                minWidth: 36,
                                                minHeight: 36,
                                              ),
                                              padding: EdgeInsets.zero,
                                              icon: Icon(
                                                Icons.delete,
                                                color: Colors.red.shade700,
                                                size: 20,
                                              ),
                                              onPressed: () =>
                                                  _intentarEliminarCliente(
                                                    cliente,
                                                  ),
                                            ),
                                          ],
                                        ),

                                        Text(
                                          'Estado: ${cliente.estado}',
                                          style: TextStyle(
                                            color: colorEstado,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        SizedBox(height: 8),

                                        Row(
                                          children: [
                                            Icon(
                                              Icons.phone,
                                              size: 18,
                                              color: Colors.grey.shade700,
                                            ),
                                            SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                cliente.telefono,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black87,
                                                ),
                                                overflow:
                                                    TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 4),

                                        Row(
                                          children: [
                                            Icon(
                                              Icons.info_outline,
                                              size: 18,
                                              color: Color(0xFF7B2D3B),
                                            ),
                                            SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                'Servicio: ${cliente.ultimoServicio}',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black87,
                                                ),
                                                overflow:
                                                    TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 8),

                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: OutlinedButton.icon(
                                            onPressed: () =>
                                                _mostrarDetalle(cliente),
                                            icon: Icon(
                                              Icons.visibility_outlined,
                                              size: 18,
                                            ),
                                            label: Text('Detalle'),
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor:
                                                  Color(0xFF7B2D3B),
                                              side: BorderSide(
                                                color: Color(0xFF7B2D3B),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              visualDensity:
                                                  VisualDensity.compact,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Divider(
                              height: 1,
                              thickness: 1,
                              indent: 16,
                              endIndent: 16,
                            ),
                          ],
                        );
                      },
                    ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF7B2D3B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          FormularioCliente(clientes: widget.clientes),
                    ),
                  );

                  setState(() {});
                },
                child: Text(
                  '+ Registrar cliente',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}