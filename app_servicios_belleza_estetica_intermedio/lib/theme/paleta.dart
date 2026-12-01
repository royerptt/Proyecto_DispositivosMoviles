import 'package:flutter/material.dart';

import '../models/models.dart';

abstract final class Paleta {
  static const vino = Color(0xFF7B2D3B);
  static const fondo = Color(0xFFFAF6F2);
  static const borde = Color(0xFFE8D5CC);
  static const rosa = Color(0xFFFDE8EC);
  static const amarillo = Color(0xFFFFF5CC);
  static const menta = Color(0xFFE5F4E8);
  static const rojo = Color(0xFFF44336);
  static const verde = Color(0xFF4CAF50);

  static const categorias = [
    Color(0xFF7B2D3B),
    Color(0xFFD98B9C),
    Color(0xFFE9B44C),
    Color(0xFF72A98F),
    Color(0xFF8A78B8),
  ];

  static Color colorEstado(EstadoCita estado) => switch (estado) {
    EstadoCita.pendiente => const Color(0xFFFF8F00),
    EstadoCita.atendida => verde,
    EstadoCita.cancelada => rojo,
  };
}
