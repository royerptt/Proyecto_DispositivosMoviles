import 'package:flutter/material.dart';
import '../models/servicio.dart';
import 'formulario_servicios.dart';

class ListaServicios extends StatefulWidget {
  final List<Servicio> servicios;

  const ListaServicios({
    super.key,
    required this.servicios,
  });

  @override
  State<ListaServicios> createState() => _ListaServiciosState();
}

class _ListaServiciosState extends State<ListaServicios> {
  static const Color colorVino = Color(0xFF7B2D3B);
  static const Color colorFondoApp = Color(0xFFFAF6F2);

  IconData _iconoPorServicio(String nombre) {
    final n = nombre.toLowerCase();
    if (n.contains('corte') || n.contains('peinado')) return Icons.content_cut;
    if (n.contains('lavado')) return Icons.water_drop;
    if (n.contains('tinte')) return Icons.palette;
    if (n.contains('manicure') || n.contains('pedicure')) return Icons.back_hand;
    return Icons.spa;
  }

  @override
  Widget build(BuildContext context) {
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
                'Servicios Básicos',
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(
              'Servicios esenciales',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: widget.servicios.isEmpty
                ? Center(
                    child: Text(
                      'No hay servicios registrados',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    itemCount: widget.servicios.length,
                    itemBuilder: (context, index) {
                      final servicio = widget.servicios[index];

                      return Container(
                        color: servicio.colorFondo,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _iconoPorServicio(servicio.nombre),
                              size: 36,
                              color: const Color.fromARGB(255, 2, 115, 134),
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    servicio.nombre,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    servicio.descripcion,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Bs. ${servicio.precio.toStringAsFixed(0)}',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 9, 4, 83),
                              ),
                            ),
                          ],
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
                  backgroundColor: const Color.fromARGB(255, 109, 32, 83),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FormularioServicios(
                        servicios: widget.servicios,
                      ),
                    ),
                  );

                  setState(() {});
                },
                child: Text(
                  '+  Registrar Servicio',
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