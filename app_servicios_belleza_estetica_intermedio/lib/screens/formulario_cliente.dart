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
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController telefonoController = TextEditingController();
  final TextEditingController ultimoServicioController = TextEditingController();

  String categoria = 'Regular';
  String estado = 'Activo';
  String genero = 'Mujer';

  @override
  void dispose() {
    nombreController.dispose();
    telefonoController.dispose();
    ultimoServicioController.dispose();
    super.dispose();
  }

  Widget _opcionGenero(String valor, String emoji) {
    final seleccionado = genero == valor;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => genero = valor),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: seleccionado ? colorVino.withValues(alpha: 0.12) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: seleccionado ? colorVino : Colors.black26,
              width: seleccionado ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: TextStyle(fontSize: 22)),
              SizedBox(width: 8),
              Text(
                valor,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: seleccionado ? FontWeight.bold : FontWeight.w500,
                  color: seleccionado ? colorVino : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondoApp,
      appBar: AppBar(
        title: Text('Registrar cliente'),
        backgroundColor: colorVino,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: 'Nombre del cliente',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: telefonoController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Número de teléfono',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Género',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                _opcionGenero('Mujer', '👩'),
                SizedBox(width: 12),
                _opcionGenero('Hombre', '👨'),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Categoría del cliente',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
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
            SizedBox(height: 16),
            Text(
              'Estado',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: estado,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: ['Activo', 'En cita', 'Inactivo'].map((valor) {
                return DropdownMenuItem(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  estado = valor ?? 'Activo';
                });
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: ultimoServicioController,
              decoration: InputDecoration(
                labelText: 'Último servicio (opcional)',
                hintText: 'Ej. Corte, Lavado...',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 28),
            SizedBox(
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
                onPressed: guardarCliente,
                child: Text(
                  'Guardar cliente',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void guardarCliente() {
    final nombre = nombreController.text.trim();
    final telefono = telefonoController.text.trim();
    final ultimo = ultimoServicioController.text.trim();

    if (nombre.isEmpty || telefono.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Complete nombre y teléfono'),
        ),
      );
      return;
    }

    final nuevoCliente = Cliente(
      nombre: nombre,
      telefono: telefono,
      categoria: categoria,
      estado: estado,
      ultimoServicio: ultimo.isEmpty ? 'Sin servicio' : ultimo,
      genero: genero,
    );

    setState(() {
      widget.clientes.add(nuevoCliente);
    });

    nombreController.clear();
    telefonoController.clear();
    ultimoServicioController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cliente registrado correctamente'),
      ),
    );
  }
}