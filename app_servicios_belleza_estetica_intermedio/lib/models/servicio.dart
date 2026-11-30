import 'package:flutter/material.dart';

class Servicio {
  String nombre;
  String descripcion;
  double precio;
  Color colorFondo;

  Servicio({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    this.colorFondo = const Color(0xFFFCE4EC),
  });
}