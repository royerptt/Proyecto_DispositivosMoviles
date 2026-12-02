import 'package:flutter/material.dart';

class Servicio {
  final int id;
  final String nombre;
  final String categoria;
  final double precio;
  final int duracionMin;
  final String descripcion;
  final Color colorFondo;

  const Servicio(
    this.id,
    this.nombre,
    this.categoria,
    this.precio,
    this.duracionMin, {
    this.descripcion = '',
    this.colorFondo = const Color(0xFFFCE4EC),
  });
}