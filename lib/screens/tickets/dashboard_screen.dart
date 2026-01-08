import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';
import '../../services/ticket_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TicketService _ticketService = TicketService();

  bool _isLoading = true;
  String? _error;
  List<TicketModel> _tickets = [];

  int get _total => _tickets.length;
  int get _abiertos =>
      _tickets.where((t) => t.estado != 'finalizado').length;
  int get _finalizados =>
      _tickets.where((t) => t.estado == 'finalizado').length;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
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
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(
          'Error cargando dashboard:\n$_error',
          textAlign: TextAlign.center,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadDashboard,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _DashboardCard(
            title: 'Total de tickets',
            value: _total.toString(),
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          _DashboardCard(
            title: 'Tickets abiertos',
            value: _abiertos.toString(),
            color: Colors.orange,
          ),
          const SizedBox(height: 12),
          _DashboardCard(
            title: 'Tickets finalizados',
            value: _finalizados.toString(),
            color: Colors.green,
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _DashboardCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 16)),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
