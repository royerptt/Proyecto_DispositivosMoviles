String horaTexto(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

String fechaTexto(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

String bs(double v) => 'Bs ${v.toStringAsFixed(0)}';

double? variacion(num actual, num anterior) =>
    anterior == 0 ? null : (actual - anterior) / anterior * 100;
