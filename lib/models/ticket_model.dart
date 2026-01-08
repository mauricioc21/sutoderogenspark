class TicketModel {
  final String id;

  final String titulo;
  final String descripcion;
  final String tipoServicio;
  final String prioridad;
  final String estado;

  final String clienteId;
  final String clienteNombre;
  final String? clienteTelefono;
  final String? clienteEmail;

  final String? propiedadId;
  final String? propiedadDireccion;

  final String? maestroId;
  final String? maestroNombre;

  final double? presupuestoEstimado;
  final double? costoReal;

  final DateTime? fechaProgramada;
  final DateTime? fechaInicio;
  final DateTime? fechaFin;
  final DateTime? fechaCreacion;
  final DateTime? fechaActualizacion;

  final List<String> fotosAntes;
  final List<String> fotosDurante;
  final List<String> fotosDespues;

  final String? notasCliente;
  final String? notasMaestro;

  TicketModel({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.tipoServicio,
    required this.prioridad,
    required this.estado,
    required this.clienteId,
    required this.clienteNombre,
    this.clienteTelefono,
    this.clienteEmail,
    this.propiedadId,
    this.propiedadDireccion,
    this.maestroId,
    this.maestroNombre,
    this.presupuestoEstimado,
    this.costoReal,
    this.fechaProgramada,
    this.fechaInicio,
    this.fechaFin,
    this.fechaCreacion,
    this.fechaActualizacion,
    this.fotosAntes = const [],
    this.fotosDurante = const [],
    this.fotosDespues = const [],
    this.notasCliente,
    this.notasMaestro,
  });

  // ===============================
  // FROM MAP (BACKEND → APP)
  // ===============================
  factory TicketModel.fromMap(Map<String, dynamic> data) {
    DateTime? parseDate(dynamic value) {
      if (value == null) return null;
      if (value is String) return DateTime.tryParse(value);
      return null;
    }

    return TicketModel(
      id: data['id'] ?? '',
      titulo: data['titulo'] ?? '',
      descripcion: data['descripcion'] ?? '',
      tipoServicio: data['tipoServicio'] ?? '',
      prioridad: data['prioridad'] ?? 'media',
      estado: data['estado'] ?? 'nuevo',
      clienteId: data['clienteId'] ?? '',
      clienteNombre: data['clienteNombre'] ?? '',
      clienteTelefono: data['clienteTelefono'],
      clienteEmail: data['clienteEmail'],
      propiedadId: data['propiedadId'],
      propiedadDireccion: data['propiedadDireccion'],
      maestroId: data['maestroId'],
      maestroNombre: data['maestroNombre'],
      presupuestoEstimado:
          (data['presupuestoEstimado'] as num?)?.toDouble(),
      costoReal: (data['costoReal'] as num?)?.toDouble(),
      fechaProgramada: parseDate(data['fechaProgramada']),
      fechaInicio: parseDate(data['fechaInicio']),
      fechaFin: parseDate(data['fechaFin']),
      fechaCreacion: parseDate(data['fechaCreacion']),
      fechaActualizacion: parseDate(data['fechaActualizacion']),
      fotosAntes: List<String>.from(data['fotosAntes'] ?? []),
      fotosDurante: List<String>.from(data['fotosDurante'] ?? []),
      fotosDespues: List<String>.from(data['fotosDespues'] ?? []),
      notasCliente: data['notasCliente'],
      notasMaestro: data['notasMaestro'],
    );
  }
}
