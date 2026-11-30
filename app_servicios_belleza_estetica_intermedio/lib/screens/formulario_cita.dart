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
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  String? clienteSeleccionado;
  String servicioSeleccionado = 'Corte de cabello';
  String estadoSeleccionado = 'Pendiente';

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
            DropdownButtonFormField<String>(
              initialValue: clienteSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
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
                filled: true,
                fillColor: Colors.white,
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
            Text('Estado de la cita'),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: estadoSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              items: ['Pendiente', 'Atendido', 'Cancelado'].map((estado) {
                return DropdownMenuItem(
                  value: estado,
                  child: Text(estado),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  estadoSeleccionado = valor ?? 'Pendiente';
                });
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
      estado: estadoSeleccionado,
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