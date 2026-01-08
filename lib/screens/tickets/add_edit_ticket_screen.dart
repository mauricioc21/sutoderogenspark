import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';
import '../../services/api_service.dart';

class AddEditTicketScreen extends StatefulWidget {
  final TicketModel? ticket;

  const AddEditTicketScreen({Key? key, this.ticket}) : super(key: key);

  @override
  State<AddEditTicketScreen> createState() => _AddEditTicketScreenState();
}

class _AddEditTicketScreenState extends State<AddEditTicketScreen> {
  final _formKey = GlobalKey<FormState>();
  final ApiService _apiService = ApiService();

  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _clienteNombreController =
      TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.ticket != null) {
      _tituloController.text = widget.ticket!.titulo;
      _descripcionController.text = widget.ticket!.descripcion;
      _clienteNombreController.text = widget.ticket!.clienteNombre;
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descripcionController.dispose();
    _clienteNombreController.dispose();
    super.dispose();
  }

Future<void> _saveTicket() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _isLoading = true);

  try {
    final ticketId = await _ticketService.createTicket(
      titulo: _tituloController.text.trim(),
      descripcion: _descripcionController.text.trim(),
      tipoServicio: 'general',
      prioridad: 'media',
      clienteId: 'auto', // 🔐 backend usa el UID del token
      clienteNombre: _clienteNombreController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Ticket creado correctamente'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context, true);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('❌ Error creando ticket:\n$e'),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ticket == null ? 'Nuevo Ticket' : 'Editar Ticket'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) =>
                  v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descripcionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
              maxLines: 4,
              validator: (v) =>
                  v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _clienteNombreController,
              decoration:
                  const InputDecoration(labelText: 'Nombre del cliente'),
              validator: (v) =>
                  v == null || v.isEmpty ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveTicket,
              child: _isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar Ticket'),
            ),
          ],
        ),
      ),
    );
  }
}
