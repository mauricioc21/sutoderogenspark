import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';
import '../../services/ticket_service.dart';

class TicketDetailScreen extends StatefulWidget {
  final TicketModel ticket;

  const TicketDetailScreen({Key? key, required this.ticket}) : super(key: key);

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  final TicketService _ticketService = TicketService();

  late TicketModel _ticket;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _ticket = widget.ticket;
  }

  Future<void> _updateTicket({
    String? estado,
    String? notasMaestro,
  }) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await _ticketService.updateTicket(
        _ticket.id,
        {
          if (estado != null) 'estado': estado,
          if (notasMaestro != null) 'notasMaestro': notasMaestro,
        },
      );

      if (!mounted) return;

      setState(() {
        _ticket = TicketModel(
          id: _ticket.id,
          codigo: _ticket.codigo,
          titulo: _ticket.titulo,
          descripcion: _ticket.descripcion,
          tipoServicio: _ticket.tipoServicio,
          prioridad: _ticket.prioridad,
          estado: estado ?? _ticket.estado,
          clienteId: _ticket.clienteId,
          clienteNombre: _ticket.clienteNombre,
          clienteTelefono: _ticket.clienteTelefono,
          clienteEmail: _ticket.clienteEmail,
          propiedadId: _ticket.propiedadId,
          propiedadDireccion: _ticket.propiedadDireccion,
          lat: _ticket.lat,
          lng: _ticket.lng,
          maestroId: _ticket.maestroId,
          maestroNombre: _ticket.maestroNombre,
          presupuestoEstimado: _ticket.presupuestoEstimado,
          costoReal: _ticket.costoReal,
          fechaProgramada: _ticket.fechaProgramada,
          fechaInicio: _ticket.fechaInicio,
          fechaFin: _ticket.fechaFin,
          fechaCreacion: _ticket.fechaCreacion,
          fechaActualizacion: DateTime.now(),
          fotosAntes: _ticket.fotosAntes,
          fotosDurante: _ticket.fotosDurante,
          fotosDespues: _ticket.fotosDespues,
          notasCliente: _ticket.notasCliente,
          notasMaestro: notasMaestro ?? _ticket.notasMaestro,
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ticket actualizado')),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $_error')),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_ticket.titulo),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _ticket.descripcion,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text('Estado: ${_ticket.estado}'),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const Spacer(),
            ElevatedButton(
              onPressed: () => _updateTicket(estado: 'finalizado'),
              child: const Text('Marcar como finalizado'),
            ),
          ],
        ),
      ),
    );
  }
}
