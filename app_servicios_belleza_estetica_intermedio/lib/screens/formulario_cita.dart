import 'package:flutter/material.dart';

import '../data/repositorio.dart';
import '../models/cita.dart';

class FormularioCita extends StatefulWidget {
  final DateTime? diaInicial;

  const FormularioCita({super.key, this.diaInicial});

  @override
  State<FormularioCita> createState() => _FormularioCitaState();
}

class _FormularioCitaState extends State<FormularioCita> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  int? clienteSeleccionado;
  int? servicioSeleccionado;
  EstadoCita estadoSeleccionado = EstadoCita.pendiente;

  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;

  @override
  void initState() {
    super.initState();

    fechaSeleccionada = widget.diaInicial;
    if (repo.clientes.isNotEmpty) {
      clienteSeleccionado = repo.clientes.first.id;
    }
    if (repo.servicios.isNotEmpty) {
      servicioSeleccionado = repo.servicios.first.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondoApp,
      appBar: AppBar(
        title: Text('Agendar cita'),
        backgroundColor: colorVino,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Seleccione el cliente'),
            SizedBox(height: 10),
            DropdownButtonFormField<int>(
              initialValue: clienteSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              items: repo.clientes.map((cliente) {
                return DropdownMenuItem(
                  value: cliente.id,
                  child: Text(cliente.nombre),
                );
              }).toList(),
              onChanged: (valor) =>
                  setState(() => clienteSeleccionado = valor),
            ),
            SizedBox(height: 20),
            Text('Seleccione el servicio'),
            SizedBox(height: 10),
            DropdownButtonFormField<int>(
              initialValue: servicioSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              items: repo.servicios.map((servicio) {
                return DropdownMenuItem(
                  value: servicio.id,
                  child: Text(servicio.nombre),
                );
              }).toList(),
              onChanged: (valor) =>
                  setState(() => servicioSeleccionado = valor),
            ),
            SizedBox(height: 20),
            Text('Estado de la cita'),
            SizedBox(height: 10),
            DropdownButtonFormField<EstadoCita>(
              initialValue: estadoSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              items: EstadoCita.values.map((estado) {
                return DropdownMenuItem(
                  value: estado,
                  child: Text(switch (estado) {
                    EstadoCita.pendiente => 'Pendiente',
                    EstadoCita.atendida => 'Atendida',
                    EstadoCita.cancelada => 'Cancelada',
                  }),
                );
              }).toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() => estadoSeleccionado = valor);
                }
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA64D66),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: seleccionarFecha,
                      child: Text(
                        fechaSeleccionada == null
                            ? 'Seleccionar fecha'
                            : '${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12), // Espacio horizontal entre ambos botones
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA64D66),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: seleccionarHora,
                      child: Text(
                        horaSeleccionada == null
                            ? 'Seleccionar hora'
                            : horaSeleccionada!.format(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF521828),
                  foregroundColor: const Color(0xFFFFFFFF),
                ),
                onPressed: guardarCita,
                child: Text(
                  'Guardar cita',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void seleccionarFecha() async {
    DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: fechaSeleccionada ?? widget.diaInicial ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  void seleccionarHora() async {
    TimeOfDay? hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (hora != null) {
      setState(() {
        horaSeleccionada = hora;
      });
    }
  }

  void guardarCita() {
    if (clienteSeleccionado == null ||
        servicioSeleccionado == null ||
        fechaSeleccionada == null ||
        horaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );

      return;
    }

    final fecha = DateTime(
      fechaSeleccionada!.year,
      fechaSeleccionada!.month,
      fechaSeleccionada!.day,
      horaSeleccionada!.hour,
      horaSeleccionada!.minute,
    );
    final error = repo.agregarCita(
      clienteSeleccionado!,
      servicioSeleccionado!,
      fecha,
      const [],
      estado: estadoSeleccionado,
    );
    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pop(context);
  }
}