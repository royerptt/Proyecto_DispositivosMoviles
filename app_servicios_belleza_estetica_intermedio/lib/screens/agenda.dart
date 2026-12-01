import 'package:flutter/material.dart';

import '../data/repositorio.dart';
import '../models/models.dart';
import '../theme/paleta.dart';

/// Agenda del día. Al marcar una cita como atendida, el repositorio notifica
/// y la pantalla de Reportes se recalcula automáticamente.
class AgendaPantalla extends StatefulWidget {
  const AgendaPantalla({super.key});
  @override
  State<AgendaPantalla> createState() => _AgendaPantallaState();
}

class _AgendaPantallaState extends State<AgendaPantalla> {
  DateTime _dia = DateTime.now();

  void _mensaje(String t, {Color? color}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(t), backgroundColor: color));
  }

  Future<void> _elegirDia() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _dia,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (d != null) setState(() => _dia = d);
  }

  void _cambiar(Cita c, EstadoCita nuevo) {
    final ok = repo.cambiarEstado(c, nuevo);
    if (!ok) {
      _mensaje(
        'No se puede: ese horario ya está ocupado por otra cita.',
        color: Paleta.rojo,
      );
    } else if (nuevo == EstadoCita.atendida) {
      _mensaje(
        'Cita atendida. Los reportes se actualizaron.',
        color: Paleta.verde,
      );
    }
  }

  void _nuevaCita() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: _FormularioCita(dia: _dia),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: repo,
      builder: (context, _) {
        final citas = repo.citasDelDia(_dia);
        final atendidas = citas
            .where((c) => c.estado == EstadoCita.atendida)
            .toList();
        double ingresos = 0;
        for (final c in atendidas) {
          ingresos += repo.montoCita(c);
        }

        return Scaffold(
          backgroundColor: Paleta.fondo,
          appBar: AppBar(
            backgroundColor: Paleta.vino,
            foregroundColor: Colors.white,
            title: const Text(
              'Agenda del día',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                tooltip: 'Simular día de trabajo',
                icon: const Icon(Icons.play_circle_fill),
                onPressed: () {
                  repo.simularDia();
                  _mensaje(
                    'Simulación: se procesaron las citas pendientes de hoy.',
                  );
                },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: Paleta.vino,
            foregroundColor: Colors.white,
            onPressed: _nuevaCita,
            icon: const Icon(Icons.add),
            label: const Text('Nueva cita'),
          ),
          body: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () => setState(
                      () => _dia = _dia.subtract(const Duration(days: 1)),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _elegirDia,
                    icon: const Icon(Icons.calendar_month),
                    label: Text(
                      fechaTexto(_dia),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () => setState(
                      () => _dia = _dia.add(const Duration(days: 1)),
                    ),
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Paleta.menta,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Atendidas: ${atendidas.length} de ${citas.length}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Ingresos: ${bs(ingresos)}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: citas.isEmpty
                    ? const Center(child: Text('No hay citas este día'))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(14, 4, 14, 90),
                        itemCount: citas.length,
                        itemBuilder: (_, i) => _tarjeta(citas[i]),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _tarjeta(Cita c) {
    final serv = repo.servicioDe(c.servicioId);
    final atendida = c.estado == EstadoCita.atendida;
    final cancelada = c.estado == EstadoCita.cancelada;
    final prods = c.productoIds
        .map((id) => repo.productoDe(id).nombre)
        .join(', ');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: cancelada
            ? const Color(0xFFF3E3E3)
            : (atendida ? Paleta.menta : Colors.white),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Paleta.borde),
      ),
      child: ListTile(
        leading: Text(
          horaTexto(c.fecha),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        title: Text(
          repo.clienteDe(c.clienteId).nombre,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: cancelada ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${serv.nombre} · ${serv.duracionMin} min'
          '${prods.isEmpty ? '' : '\nProductos: $prods'}',
        ),
        isThreeLine: prods.isNotEmpty,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: atendida
                  ? 'Marcar como pendiente'
                  : 'Marcar como atendida',
              icon: Icon(
                atendida ? Icons.check_circle : Icons.radio_button_unchecked,
                color: Paleta.colorEstado(c.estado),
                size: 28,
              ),
              onPressed: () => _cambiar(
                c,
                atendida ? EstadoCita.pendiente : EstadoCita.atendida,
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'cancelar') _cambiar(c, EstadoCita.cancelada);
                if (v == 'pendiente') _cambiar(c, EstadoCita.pendiente);
                if (v == 'eliminar') repo.eliminarCita(c);
              },
              itemBuilder: (_) => [
                if (!cancelada)
                  const PopupMenuItem(
                    value: 'cancelar',
                    child: Text('Cancelar cita'),
                  ),
                if (cancelada)
                  const PopupMenuItem(
                    value: 'pendiente',
                    child: Text('Reactivar cita'),
                  ),
                const PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Formulario (bottom sheet) para agendar una cita, con validación de horario.
class _FormularioCita extends StatefulWidget {
  final DateTime dia;
  const _FormularioCita({required this.dia});
  @override
  State<_FormularioCita> createState() => _FormularioCitaState();
}

class _FormularioCitaState extends State<_FormularioCita> {
  late int _clienteId = repo.clientes.first.id;
  late int _servicioId = repo.servicios.first.id;
  late DateTime _fecha = DateTime(
    widget.dia.year,
    widget.dia.month,
    widget.dia.day,
    10,
    0,
  );
  final List<int> _productos = [];
  String? _error;

  Future<void> _elegirHora() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_fecha),
    );
    if (t != null) {
      setState(
        () => _fecha = DateTime(
          _fecha.year,
          _fecha.month,
          _fecha.day,
          t.hour,
          t.minute,
        ),
      );
    }
  }

  void _guardar() {
    final error = repo.agregarCita(_clienteId, _servicioId, _fecha, _productos);
    if (error != null) {
      setState(() => _error = error);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nueva cita',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Paleta.vino,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _clienteId,
            decoration: const InputDecoration(
              labelText: 'Cliente',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final c in repo.clientes)
                DropdownMenuItem(value: c.id, child: Text(c.nombre)),
            ],
            onChanged: (v) => setState(() => _clienteId = v!),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _servicioId,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Servicio',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final s in repo.servicios)
                DropdownMenuItem(
                  value: s.id,
                  child: Text(
                    '${s.nombre} (${bs(s.precio)} · ${s.duracionMin} min)',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (v) => setState(() => _servicioId = v!),
          ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today),
            title: Text('Fecha: ${fechaTexto(_fecha)}'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.access_time),
            title: Text('Hora: ${horaTexto(_fecha)}'),
            trailing: TextButton(
              onPressed: _elegirHora,
              child: const Text('Cambiar'),
            ),
          ),
          const Text('Productos vendidos (opcional)'),
          Wrap(
            spacing: 8,
            children: [
              for (final p in repo.productos)
                FilterChip(
                  label: Text('${p.nombre} (${bs(p.precio)})'),
                  selected: _productos.contains(p.id),
                  onSelected: (sel) => setState(() {
                    sel ? _productos.add(p.id) : _productos.remove(p.id);
                  }),
                ),
            ],
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                _error!,
                style: const TextStyle(
                  color: Paleta.rojo,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Paleta.vino),
              onPressed: _guardar,
              icon: const Icon(Icons.save),
              label: const Text('Guardar cita'),
            ),
          ),
        ],
      ),
    );
  }
}
