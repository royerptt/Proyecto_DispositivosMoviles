import 'package:flutter/material.dart';

import '../data/repositorio.dart';

class FormularioServicios extends StatefulWidget {
  const FormularioServicios({super.key});

  @override
  State<FormularioServicios> createState() => _FormularioServiciosState();
}

class _FormularioServiciosState extends State<FormularioServicios> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController precioController = TextEditingController();
  final TextEditingController duracionController = TextEditingController(
    text: '30',
  );
  String categoriaSeleccionada = 'Cabello';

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
    duracionController.dispose();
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
            DropdownButtonFormField<String>(
              initialValue: categoriaSeleccionada,
              decoration: InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
              items:
                  const [
                    'Cabello',
                    'Uñas',
                    'Rostro',
                    'Maquillaje',
                    'Cuerpo',
                    'Otros',
                  ].map((categoria) {
                    return DropdownMenuItem(
                      value: categoria,
                      child: Text(categoria),
                    );
                  }).toList(),
              onChanged: (categoria) {
                if (categoria != null) {
                  setState(() => categoriaSeleccionada = categoria);
                }
              },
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
            TextField(
              controller: duracionController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Duración (minutos)',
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
    final duracion = int.tryParse(duracionController.text.trim());

    if (nombre.isEmpty ||
        descripcion.isEmpty ||
        precio == null ||
        precio <= 0 ||
        duracion == null ||
        duracion <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Complete nombre y descripción, e indique precio y duración válidos',
          ),
        ),
      );
      return;
    }

    repo.agregarServicio(
      nombre: nombre,
      descripcion: descripcion,
      categoria: categoriaSeleccionada,
      precio: precio,
      duracionMin: duracion,
      colorFondo: colorSeleccionado,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Servicio registrado correctamente')),
    );

    nombreController.clear();
    descripcionController.clear();
    precioController.clear();
  }
}
