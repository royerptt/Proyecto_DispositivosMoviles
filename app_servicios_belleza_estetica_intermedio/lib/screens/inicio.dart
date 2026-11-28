import 'package:flutter/material.dart';
import '../models/cliente.dart';
import '../models/cita.dart';
import 'formulario_cliente.dart';
import 'lista_clientes.dart';
import 'formulario_cita.dart';
import 'lista_citas.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  List<Cliente> clientes = [];
  List<Cita> citas = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ABC - Centro de Belleza'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.spa,
              size: 90,
              color: Colors.pink,
            ),
            SizedBox(height: 15),
            Text(
              'Bienvenido a ABC',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          FormularioCliente(clientes: clientes),
                    ),
                  );
                  setState(() {});
                },
                child: Text('Registrar cliente'),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ListaClientes(clientes: clientes),
                    ),
                  );
                },
                child: Text('Ver clientes'),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (clientes.isEmpty) {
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
                      builder: (context) => FormularioCita(
                        clientes: clientes,
                        citas: citas,
                      ),
                    ),
                  );

                  setState(() {});
                },
                child: Text('Agendar cita'),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ListaCitas(citas: citas),
                    ),
                  );
                },
                child: Text('Ver citas'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
