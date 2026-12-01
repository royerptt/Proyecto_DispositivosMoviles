import 'package:flutter/material.dart';

import '../data/repositorio.dart';
import '../models/models.dart';
import '../theme/paleta.dart';
import '../widgets/graficos.dart';

/// Reportes conectados a la agenda: se recalculan cada vez que el repositorio
/// avisa (notifyListeners), por ejemplo al marcar una cita como atendida.
class ReportesPantalla extends StatefulWidget {
  const ReportesPantalla({super.key});
  @override
  State<ReportesPantalla> createState() => _ReportesPantallaState();
}

class _ReportesPantallaState extends State<ReportesPantalla> {
  int _dias = 30;

  Widget _kpiCard({
    required IconData icono,
    required String titulo,
    required String valor,
    required String pie,
    required Color fondo,
    bool? sube,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Paleta.borde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icono, color: Paleta.vino, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  titulo,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          Text(
            valor,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Paleta.vino,
            ),
          ),
          Text(
            pie,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: sube == null
                  ? Colors.black54
                  : (sube ? Paleta.verde : Paleta.rojo),
            ),
          ),
        ],
      ),
    );
  }

  Widget _seccionCard({
    required IconData icono,
    required String titulo,
    String? subtitulo,
    required Widget hijo,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Paleta.borde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, color: Paleta.vino),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Paleta.vino,
                  ),
                ),
              ),
            ],
          ),
          if (subtitulo != null) ...[
            const SizedBox(height: 4),
            Text(subtitulo, style: const TextStyle(color: Colors.black54)),
          ],
          const SizedBox(height: 12),
          hijo,
        ],
      ),
    );
  }

  Widget _mensajeVacio(String texto) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Center(child: Text(texto, textAlign: TextAlign.center)),
  );

  Widget _barraPorcentaje(String nombre, double porcentaje, double maximo) {
    final fraccion = maximo == 0 ? 0.0 : (porcentaje / maximo).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 112,
            child: Text(nombre, style: const TextStyle(fontSize: 12)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: fraccion,
                minHeight: 10,
                color: Paleta.vino,
                backgroundColor: Paleta.rosa,
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 52,
            child: Text(
              '${porcentaje.toStringAsFixed(1)}%',
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _rankingFila(int puesto, String nombre, String detalle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: Paleta.rosa,
            foregroundColor: Paleta.vino,
            child: Text('$puesto', style: const TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  detalle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: repo,
      builder: (context, _) {
        final r = repo.reporte(_dias);
        return Scaffold(
          backgroundColor: Paleta.fondo,
          appBar: AppBar(
            backgroundColor: Paleta.vino,
            foregroundColor: Colors.white,
            title: const Text(
              'Reportes',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
            children: [
              _selectorPeriodo(),
              const SizedBox(height: 8),
              _bannerConexion(),
              const SizedBox(height: 12),
              _kpis(r),
              const SizedBox(height: 12),
              _graficoCitas(r),
              _graficoCategorias(r),
              _horarios(r),
              _clientes(r),
              _servicios(r),
              _productos(r),
              _insights(r),
            ],
          ),
        );
      },
    );
  }

  // ---------- Selector de periodo ----------
  Widget _selectorPeriodo() {
    return SegmentedButton<int>(
      segments: const [
        ButtonSegment(value: 7, label: Text('7 días')),
        ButtonSegment(value: 15, label: Text('15 días')),
        ButtonSegment(value: 30, label: Text('30 días')),
      ],
      selected: {_dias},
      onSelectionChanged: (s) => setState(() => _dias = s.first),
    );
  }

  Widget _bannerConexion() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Paleta.amarillo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.sync, size: 18, color: Paleta.vino),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Reportes para mejorar los servicios, reforzados con agendas. '
              'Se actualizan al marcar una cita como atendida.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- KPIs ----------
  Widget _kpis(Reporte r) {
    final vCitas = variacion(r.citasAtendidas, r.citasAnterior);
    final vIng = variacion(r.ingresos, r.ingresosAnterior);
    final top = r.topServicios.isEmpty ? null : r.topServicios.first;

    String textoVar(double? v) => v == null
        ? 'Sin datos del periodo anterior'
        : '${v >= 0 ? '↑' : '↓'} ${v.abs().toStringAsFixed(1)}% vs periodo anterior';

    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        mainAxisExtent: 124,
      ),
      children: [
        _kpiCard(
          icono: Icons.event_available,
          titulo: 'Citas atendidas',
          valor: '${r.citasAtendidas}',
          pie: textoVar(vCitas),
          fondo: Paleta.amarillo,
          sube: vCitas == null ? null : vCitas >= 0,
        ),
        _kpiCard(
          icono: Icons.groups,
          titulo: 'Clientes frecuentes',
          valor: '${r.clientesFrecuentes}',
          pie: r.totalClientes == 0
              ? ''
              : '${(r.clientesFrecuentes / r.totalClientes * 100).toStringAsFixed(1)}% del total de clientes',
          fondo: Paleta.menta,
        ),
        _kpiCard(
          icono: Icons.payments,
          titulo: 'Ingreso estimado',
          valor: bs(r.ingresos),
          pie: textoVar(vIng),
          fondo: Paleta.rosa,
          sube: vIng == null ? null : vIng >= 0,
        ),
        _kpiCard(
          icono: Icons.content_cut,
          titulo: 'Más solicitado',
          valor: top?.nombre ?? '-',
          pie: top == null || r.citasAtendidas == 0
              ? 'Sin datos'
              : '${(top.cantidad / r.citasAtendidas * 100).toStringAsFixed(1)}% de las citas',
          fondo: Paleta.amarillo,
        ),
      ],
    );
  }

  // ---------- Citas por semana / día ----------
  Widget _graficoCitas(Reporte r) {
    return _seccionCard(
      icono: Icons.show_chart,
      titulo: _dias == 7 ? 'Citas por día' : 'Citas por semana',
      subtitulo: 'Evolución de citas atendidas en los últimos $_dias días',
      hijo: SizedBox(
        height: 190,
        width: double.infinity,
        child: CustomPaint(
          painter: GraficoLineas(r.serie, r.etiquetasSerie, Paleta.vino),
        ),
      ),
    );
  }

  // ---------- Servicios por categoría (dona) ----------
  Widget _graficoCategorias(Reporte r) {
    final nombres = r.porCategoria.keys.toList();
    final valores = r.porCategoria.values.map((v) => v.toDouble()).toList();
    final total = r.citasAtendidas;

    return _seccionCard(
      icono: Icons.donut_large,
      titulo: 'Servicios por categoría',
      subtitulo: 'Distribución de citas atendidas',
      hijo: total == 0
          ? _mensajeVacio('Sin citas atendidas en este periodo.')
          : Row(
              children: [
                SizedBox(
                  width: 130,
                  height: 130,
                  child: CustomPaint(
                    painter: GraficoDona(
                      valores,
                      Paleta.categorias,
                      '$total',
                      'citas',
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    children: [
                      for (int i = 0; i < nombres.length; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Container(
                                width: 11,
                                height: 11,
                                decoration: BoxDecoration(
                                  color: Paleta
                                      .categorias[i % Paleta.categorias.length],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  nombres[i],
                                  style: const TextStyle(fontSize: 12.5),
                                ),
                              ),
                              Text(
                                '${(valores[i] / total * 100).toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  // ---------- Horarios de mayor demanda ----------
  Widget _horarios(Reporte r) {
    final total = r.citasAtendidas;
    final maxPct = total == 0 ? 0.0 : r.horarios.first.cantidad / total * 100;
    return _seccionCard(
      icono: Icons.access_time,
      titulo: 'Horarios de mayor demanda',
      hijo: total == 0
          ? _mensajeVacio('Sin datos todavía.')
          : Column(
              children: [
                for (final h in r.horarios)
                  _barraPorcentaje(h.nombre, h.cantidad / total * 100, maxPct),
              ],
            ),
    );
  }

  // ---------- Clientes con mayor movimiento ----------
  Widget _clientes(Reporte r) {
    final lista = r.topClientes.take(5).toList();
    return _seccionCard(
      icono: Icons.workspace_premium,
      titulo: 'Clientes con mayor movimiento',
      subtitulo: 'Ordenados por visitas atendidas',
      hijo: lista.isEmpty
          ? _mensajeVacio('Aún no hay clientes con citas atendidas.')
          : Column(
              children: [
                for (int i = 0; i < lista.length; i++)
                  _rankingFila(
                    i + 1,
                    lista[i].nombre,
                    '${lista[i].cantidad} visitas · ${bs(lista[i].monto)}',
                  ),
              ],
            ),
    );
  }

  // ---------- Servicios más solicitados ----------
  Widget _servicios(Reporte r) {
    final lista = r.topServicios.take(5).toList();
    return _seccionCard(
      icono: Icons.content_cut,
      titulo: 'Servicios más solicitados',
      hijo: lista.isEmpty
          ? _mensajeVacio('Aún no hay servicios realizados.')
          : Column(
              children: [
                for (int i = 0; i < lista.length; i++)
                  _rankingFila(
                    i + 1,
                    lista[i].nombre,
                    '${lista[i].cantidad} citas (${(lista[i].cantidad / r.citasAtendidas * 100).toStringAsFixed(1)}%)',
                  ),
              ],
            ),
    );
  }

  // ---------- Productos más solicitados ----------
  Widget _productos(Reporte r) {
    final lista = r.topProductos.take(5).toList();
    return _seccionCard(
      icono: Icons.inventory_2,
      titulo: 'Productos más solicitados',
      subtitulo: 'Vendidos junto con citas atendidas',
      hijo: lista.isEmpty
          ? _mensajeVacio('Aún no hay productos vendidos.')
          : Column(
              children: [
                for (int i = 0; i < lista.length; i++)
                  _rankingFila(
                    i + 1,
                    lista[i].nombre,
                    '${lista[i].cantidad} uds. · ${bs(lista[i].monto)}',
                  ),
              ],
            ),
    );
  }

  // ---------- Insights y acciones sugeridas ----------
  Widget _insights(Reporte r) {
    return _seccionCard(
      icono: Icons.lightbulb,
      titulo: 'Insights y acciones sugeridas',
      hijo: Column(
        children: [
          for (final t in r.insights)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, size: 18, color: Paleta.verde),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(t, style: const TextStyle(fontSize: 13)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
