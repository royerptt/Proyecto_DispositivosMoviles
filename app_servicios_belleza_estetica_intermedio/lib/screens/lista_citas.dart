import 'package:flutter/material.dart';
import '../models/cita.dart';
import '../models/cliente.dart';
import 'formulario_cita.dart';

class ListaCitas extends StatefulWidget {
  final List<Cita> citas;
  final List<Cliente> clientes;

  const ListaCitas({
    super.key,
    required this.citas,
    required this.clientes,
  });

  @override
  State<ListaCitas> createState() => _ListaCitasState();
}

class _ListaCitasState extends State<ListaCitas> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  final List<String> estados = ['Pendiente', 'Atendido', 'Cancelado'];
  String filtroEstado = 'Todos';

  Color _colorEstado(String estado) {
    switch (estado) {
      case 'Atendido':
        return Colors.green;
      case 'Cancelado':
        return Colors.red;
      case 'Pendiente':
      default:
        return Colors.amber.shade800;
    }
  }

  void _cambiarEstadoCita(Cita cita) {
    final indiceActual = estados.indexOf(cita.estado);
    final siguienteIndice = (indiceActual + 1) % estados.length;
    setState(() {
      cita.estado = estados[siguienteIndice];
    });
  }

  void _borrarCita(Cita cita) {
    setState(() {
      widget.citas.remove(cita);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cita eliminada'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final citasFiltradas = filtroEstado == 'Todos'
        ? widget.citas
        : widget.citas.where((c) => c.estado == filtroEstado).toList();

    return Scaffold(
      backgroundColor: colorFondoApp,
      appBar: AppBar(
        backgroundColor: colorVino,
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
                'Lista de citas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(width: 78),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: DropdownButtonFormField<String>(
              initialValue: filtroEstado,
              decoration: InputDecoration(
                labelText: 'Filtrar por estado',
                prefixIcon: Icon(Icons.filter_list, color: colorVino),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              items: ['Todos', ...estados].map((estado) {
                return DropdownMenuItem(
                  value: estado,
                  child: Text(estado),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  filtroEstado = valor ?? 'Todos';
                });
              },
            ),
          ),
          Expanded(
            child: citasFiltradas.isEmpty
                ? Center(
                    child: Text(
                      widget.citas.isEmpty
                          ? 'No hay citas registradas'
                          : 'No hay citas en estado "$filtroEstado"',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    itemCount: citasFiltradas.length,
                    itemBuilder: (context, index) {
                      final cita = citasFiltradas[index];

                      return Card(
                        color: Colors.white,
                        margin: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_month,
                                size: 34,
                                color: const Color.fromARGB(255, 74, 3, 95),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cita.cliente,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Servicio: ${cita.servicio}\n'
                                      'Fecha: ${cita.fecha} • ${cita.hora}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      cita.estado,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: _colorEstado(cita.estado),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Cambiar estado',
                                onPressed: () => _cambiarEstadoCita(cita),
                                icon: Icon(
                                  Icons.sync,
                                  color: _colorEstado(cita.estado),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Borrar cita',
                                onPressed: () => _borrarCita(cita),
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: Colors.red.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorVino,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  if (widget.clientes.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Primero registre un cliente'),
                      ),
                    );
                    return;
                  }

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormularioCita(
                        clientes: widget.clientes,
                        citas: widget.citas,
                      ),
                    ),
                  );

                  setState(() {});
                },
                child: Text(
                  'Agendar cita',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}