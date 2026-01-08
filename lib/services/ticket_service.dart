import '../models/ticket_model.dart';
import 'api_service.dart';

class TicketService {
  final ApiService _api = ApiService();

  // ===============================
  // CREAR TICKET
  // ===============================
  Future<String> createTicket({
    required String titulo,
    required String descripcion,
    required String tipoServicio,
    required String prioridad,
    required String clienteId,
    required String clienteNombre,
    String? clienteTelefono,
    String? clienteEmail,
    String? propiedadDireccion,
    DateTime? fechaProgramada,
    double? presupuestoEstimado,
    String? maestroId,
    String? maestroNombre,
    List<String>? fotosAntes,
    String? notasCliente,
  }) async {
    final payload = {
      'titulo': titulo,
      'descripcion': descripcion,
      'tipoServicio': tipoServicio,
      'prioridad': prioridad,
      'clienteId': clienteId,
      'clienteNombre': clienteNombre,
      'clienteTelefono': clienteTelefono,
      'clienteEmail': clienteEmail,
      'propiedadDireccion': propiedadDireccion,
      'fechaProgramada': fechaProgramada?.toIso8601String(),
      'presupuestoEstimado': presupuestoEstimado,
      'maestroId': maestroId,
      'maestroNombre': maestroNombre,
      'fotosAntes': fotosAntes ?? [],
      'notasCliente': notasCliente,
    };

    final response = await _api.createTicket(payload);

    return response['data']['id'];
  }

  // ===============================
  // OBTENER TICKETS
  // ===============================
  Future<List<TicketModel>> getTickets() async {
    final list = await _api.getTickets();

    return list
        .map<TicketModel>(
            (e) => TicketModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}
