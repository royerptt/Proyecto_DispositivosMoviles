import 'package:flutter/material.dart';

import '../data/repositorio.dart';
import '../models/cita.dart';
import '../models/formato.dart';
import 'formulario_cita.dart';

class ListaCitas extends StatefulWidget {
  const ListaCitas({super.key});

  @override
  State<ListaCitas> createState() => _ListaCitasState();
}

class _ListaCitasState extends State<ListaCitas> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  final List<String> estados = ['Pendiente', 'Atendida', 'Cancelada'];
  String filtroEstado = 'Todos';

  String _textoEstado(EstadoCita estado) => switch (estado) {
    EstadoCita.pendiente => 'Pendiente',
    EstadoCita.atendida => 'Atendida',
    EstadoCita.cancelada => 'Cancelada',
  };

  Color _colorEstado(EstadoCita estado) => switch (estado) {
    EstadoCita.pendiente => Colors.amber.shade800,
    EstadoCita.atendida => Colors.green,
    EstadoCita.cancelada => Colors.red,
  };

  void _cambiarEstadoCita(Cita cita) {
    final nuevoEstado = switch (cita.estado) {
      EstadoCita.pendiente => EstadoCita.atendida,
      EstadoCita.atendida => EstadoCita.cancelada,
      EstadoCita.cancelada => EstadoCita.pendiente,
    };
    final ok = repo.cambiarEstado(cita, nuevoEstado);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ese horario ya está ocupado.')),
      );
      return;
    }
    setState(() {});
  }

  void _borrarCita(Cita cita) {
    repo.eliminarCita(cita);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cita eliminada'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final citasFiltradas = filtroEstado == 'Todos'
        ? repo.citas
        : repo.citas
              .where((c) => _textoEstado(c.estado) == filtroEstado)
              .toList();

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
                      repo.citas.isEmpty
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
                                      repo.clienteDe(cita.clienteId).nombre,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Servicio: ${repo.servicioDe(cita.servicioId).nombre}\n'
                                      'Fecha: ${fechaTexto(cita.fecha)} • ${horaTexto(cita.fecha)}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      _textoEstado(cita.estado),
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
                  if (repo.clientes.isEmpty) {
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
                      builder: (context) => const FormularioCita(),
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