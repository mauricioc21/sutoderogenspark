import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ===============================
  /// SUBIR FOTO DE TICKET
  /// ===============================
  Future<String> uploadTicketPhoto({
    required String ticketId,
    required File file,
    required String tipo, // antes | durante | despues
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Usuario no autenticado');
    }

    if (ticketId.isEmpty) {
      throw Exception('ID de ticket inválido');
    }

    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';

    final ref = _storage.ref().child(
          'tickets/$ticketId/$tipo/$fileName',
        );

    try {
      final task = await ref.putFile(
        file,
        SettableMetadata(
          contentType: 'image/jpeg',
          customMetadata: {
            'uploadedBy': user.uid,
            'ticketId': ticketId,
            'tipo': tipo,
          },
        ),
      );

      final url = await task.ref.getDownloadURL();
      return url;
    } on FirebaseException catch (e) {
      throw Exception('Error subiendo imagen: ${e.message}');
    }
  }

  /// ===============================
  /// ELIMINAR FOTO
  /// ===============================
  Future<void> deletePhoto(String url) async {
    try {
      final ref = _storage.refFromURL(url);
      await ref.delete();
    } on FirebaseException catch (e) {
      throw Exception('Error eliminando imagen: ${e.message}');
    }
  }
}
