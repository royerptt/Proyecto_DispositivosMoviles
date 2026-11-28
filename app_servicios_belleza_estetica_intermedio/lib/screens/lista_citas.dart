import 'package:flutter/material.dart';
import '../models/cita.dart';

class ListaCitas extends StatelessWidget {
  final List<Cita> citas;

  const ListaCitas({
    super.key,
    required this.citas,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de citas'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: citas.isEmpty
          ? Center(
              child: Text('No hay citas registradas'),
            )
          : ListView.builder(
              itemCount: citas.length,
              itemBuilder: (context, index) {
                final cita = citas[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(
                      Icons.calendar_month,
                      size: 35,
                      color: Colors.pink,
                    ),
                    title: Text(cita.cliente),
                    subtitle: Text(
                      'Servicio: ${cita.servicio}\n'
                      'Fecha: ${cita.fecha}\n'
                      'Hora: ${cita.hora}',
                    ),
                    trailing: Icon(
                      Icons.event_available,
                      color: Colors.green,
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
