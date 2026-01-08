import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';
import '../../services/ticket_service.dart';
import 'ticket_detail_screen.dart';

class MyAssignedTicketsScreen extends StatefulWidget {
  const MyAssignedTicketsScreen({Key? key}) : super(key: key);

  @override
  State<MyAssignedTicketsScreen> createState() =>
      _MyAssignedTicketsScreenState();
}

class _MyAssignedTicketsScreenState extends State<MyAssignedTicketsScreen> {
  final TicketService _ticketService = TicketService();

  bool _isLoading = true;
  String? _error;
  List<TicketModel> _tickets = [];

  @override
  void initState() {
    super.initState();
    _loadTickets();
  }

  Future<void> _loadTickets() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // 🔐 El backend YA devuelve solo los tickets del maestro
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
            'Error cargando tickets asignados:\n$_error',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if (_tickets.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text(
            'No tienes tickets asignados',
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis tickets asignados'),
      ),
      body: RefreshIndicator(
        onRefresh: _loadTickets,
        child: ListView.builder(
          itemCount: _tickets.length,
          itemBuilder: (context, index) {
            final ticket = _tickets[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                title: Text(ticket.titulo),
                subtitle: Text(
                  'Estado: ${ticket.estado}',
                  style: const TextStyle(fontSize: 13),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TicketDetailScreen(ticket: ticket),
                    ),
                  ).then((_) => _loadTickets());
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
