import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';
import '../../services/ticket_service.dart';
import 'ticket_detail_screen.dart';

class MaestroWorkOrderScreen extends StatefulWidget {
  const MaestroWorkOrderScreen({Key? key}) : super(key: key);

  @override
  State<MaestroWorkOrderScreen> createState() =>
      _MaestroWorkOrderScreenState();
}

class _MaestroWorkOrderScreenState extends State<MaestroWorkOrderScreen> {
  final TicketService _ticketService = TicketService();

  bool _isLoading = true;
  String? _error;
  List<TicketModel> _tickets = [];

  @override
  void initState() {
    super.initState();
    _loadWorkOrders();
  }

  Future<void> _loadWorkOrders() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // 🔐 El backend ya filtra por maestro (rol + token)
      final tickets = await _ticketService.getTickets();

      if (!mounted) return;

      setState(() {
        _tickets = tickets;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
      });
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

    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Text(
            'Error cargando órdenes:\n$_error',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if (_tickets.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text(
            'No tienes órdenes asignadas',
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Órdenes de trabajo'),
      ),
      body: RefreshIndicator(
        onRefresh: _loadWorkOrders,
        child: ListView.builder(
          itemCount: _tickets.length,
          itemBuilder: (context, index) {
            final ticket = _tickets[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(ticket.titulo),
                subtitle: Text('Estado: ${ticket.estado}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TicketDetailScreen(ticket: ticket),
                    ),
                  ).then((_) => _loadWorkOrders());
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
