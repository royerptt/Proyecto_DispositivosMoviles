import 'package:flutter/material.dart';
import '../models/cliente.dart';

class FormularioCliente extends StatefulWidget {
  final List<Cliente> clientes;

  const FormularioCliente({
    super.key,
    required this.clientes,
  });

  @override
  State<FormularioCliente> createState() => _FormularioClienteState();
}

class _FormularioClienteState extends State<FormularioCliente> {
  TextEditingController nombreController = TextEditingController();

  TextEditingController telefonoController = TextEditingController();

  String categoria = 'Regular';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registro de clientes'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Nombre del cliente'),
            SizedBox(height: 10),
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ingrese el nombre',
              ),
            ),
            SizedBox(height: 20),
            Text('Número de teléfono'),
            SizedBox(height: 10),
            TextField(
              controller: telefonoController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ingrese el teléfono',
              ),
            ),
            SizedBox(height: 20),
            Text('Categoría del cliente'),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: categoria,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: ['Regular', 'Frecuente', 'Nuevo'].map((valor) {
                return DropdownMenuItem(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  categoria = valor ?? 'Regular';
                });
              },
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: guardarCliente,
                child: Text('Guardar cliente'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void guardarCliente() {
    if (nombreController.text.trim().isEmpty ||
        telefonoController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );

      return;
    }

    Cliente nuevoCliente = Cliente(
      nombre: nombreController.text.trim(),
      telefono: telefonoController.text.trim(),
      categoria: categoria,
    );

    setState(() {
      widget.clientes.add(nuevoCliente);
    });

    nombreController.clear();
    telefonoController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cliente registrado correctamente'),
      ),
    );
  }

  @override
  void dispose() {
    nombreController.dispose();
    telefonoController.dispose();
    super.dispose();
  }
}
