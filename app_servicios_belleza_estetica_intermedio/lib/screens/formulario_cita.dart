import 'package:flutter/material.dart';
import '../models/cliente.dart';
import '../models/cita.dart';

class FormularioCita extends StatefulWidget {
  final List<Cliente> clientes;
  final List<Cita> citas;

  const FormularioCita({
    super.key,
    required this.clientes,
    required this.citas,
  });

  @override
  State<FormularioCita> createState() => _FormularioCitaState();
}

class _FormularioCitaState extends State<FormularioCita> {
  String? clienteSeleccionado;
  String servicioSeleccionado = 'Corte de cabello';

  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;

  @override
  void initState() {
    super.initState();

    if (widget.clientes.isNotEmpty) {
      clienteSeleccionado = widget.clientes.first.nombre;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agendar cita'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Seleccione el cliente'),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: clienteSeleccionado,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: widget.clientes.map((cliente) {
                return DropdownMenuItem(
                  value: cliente.nombre,
                  child: Text(cliente.nombre),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  clienteSeleccionado = valor;
                });
              },
            ),
            SizedBox(height: 20),
            Text('Seleccione el servicio'),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: servicioSeleccionado,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: [
                'Corte de cabello',
                'Manicure',
                'Pedicure',
                'Maquillaje',
                'Tinte de cabello',
                'Tratamiento facial',
              ].map((servicio) {
                return DropdownMenuItem(
                  value: servicio,
                  child: Text(servicio),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  servicioSeleccionado = valor ?? 'Corte de cabello';
                });
              },
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: seleccionarFecha,
                child: Text(
                  fechaSeleccionada == null
                      ? 'Seleccionar fecha'
                      : 'Fecha: ${fechaSeleccionada!.day}/'
                          '${fechaSeleccionada!.month}/'
                          '${fechaSeleccionada!.year}',
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: seleccionarHora,
                child: Text(
                  horaSeleccionada == null
                      ? 'Seleccionar hora'
                      : 'Hora: ${horaSeleccionada!.format(context)}',
                ),
              ),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: guardarCita,
                child: Text('Guardar cita'),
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
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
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
        fechaSeleccionada == null ||
        horaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );

      return;
    }

    Cita nuevaCita = Cita(
      cliente: clienteSeleccionado!,
      servicio: servicioSeleccionado,
      fecha: '${fechaSeleccionada!.day}/'
          '${fechaSeleccionada!.month}/'
          '${fechaSeleccionada!.year}',
      hora: horaSeleccionada!.format(context),
    );

    setState(() {
      widget.citas.add(nuevaCita);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cita registrada correctamente'),
      ),
    );
  }
}
