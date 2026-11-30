import 'package:flutter/material.dart';
import '../models/servicio.dart';

class FormularioServicios extends StatefulWidget {
  final List<Servicio> servicios;

  const FormularioServicios({
    super.key,
    required this.servicios,
  });

  @override
  State<FormularioServicios> createState() => _FormularioServiciosState();
}

class _FormularioServiciosState extends State<FormularioServicios> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController precioController = TextEditingController();

  final List<Color> coloresPastel = [
    Color(0xFFFDE8EC), // Rosa claro
    Color(0xFFFFF5CC), // Amarillo pastel
    Color(0xFFE5F4E8), // Verde pastel
    Color(0xFFECE7F8), // Lavanda pastel
    Color(0xFFE3F2FD), // Celeste pastel
  ];

  Color colorSeleccionado = Color(0xFFFDE8EC);

  @override
  void dispose() {
    nombreController.dispose();
    descripcionController.dispose();
    precioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondoApp,
      appBar: AppBar(
        title: Text('Registrar Servicio'),
        backgroundColor: colorVino,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: 'Nombre del servicio',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: descripcionController,
              decoration: InputDecoration(
                labelText: 'Descripción corta',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: precioController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Precio (Bs.)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Color de la fila',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: coloresPastel.map((color) {
                final seleccionado = colorSeleccionado == color;
                return GestureDetector(
                  onTap: () => setState(() => colorSeleccionado = color),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: seleccionado ? colorVino : Colors.black26,
                        width: seleccionado ? 3 : 1,
                      ),
                    ),
                    child: seleccionado
                        ? Icon(Icons.check, color: colorVino)
                        : null,
                  ),
                );
              }).toList(),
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
                onPressed: guardarServicio,
                child: Text(
                  'Guardar Servicio',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void guardarServicio() {
    final nombre = nombreController.text.trim();
    final descripcion = descripcionController.text.trim();
    final precio = double.tryParse(precioController.text.trim());

    if (nombre.isEmpty ||
        descripcion.isEmpty ||
        precio == null ||
        precio <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Complete nombre, descripción y un precio válido'),
        ),
      );
      return;
    }

    final nuevoServicio = Servicio(
      nombre: nombre,
      descripcion: descripcion,
      precio: precio,
      colorFondo: colorSeleccionado,
    );

    setState(() {
      widget.servicios.add(nuevoServicio);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Servicio registrado correctamente'),
      ),
    );

    nombreController.clear();
    descripcionController.clear();
    precioController.clear();
  }
}