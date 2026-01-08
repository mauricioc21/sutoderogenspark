import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// ===============================
  /// STREAM DE AUTENTICACIÓN
  /// ===============================
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// ===============================
  /// USUARIO ACTUAL
  /// ===============================
  User? get currentFirebaseUser => _auth.currentUser;

  /// ===============================
  /// LOGIN
  /// ===============================
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  /// ===============================
  /// LOGOUT
  /// ===============================
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// ===============================
  /// OBTENER TOKEN (BACKEND)
  /// ===============================
  Future<String> getIdToken() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Usuario no autenticado');
    }

    return await user.getIdToken(true);
  }

  /// ===============================
  /// OBTENER ROL DEL USUARIO
  /// ===============================
  Future<String> getUserRol() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Usuario no autenticado');
    }

    final snap = await _db.collection('users').doc(user.uid).get();

    if (!snap.exists) {
      // fallback seguro
      return 'cliente';
    }

    final data = snap.data();
    return data?['rol'] ?? 'cliente';
  }

  /// ===============================
  /// DATOS BÁSICOS DEL USUARIO
  /// ===============================
  Future<Map<String, dynamic>> getUserProfile() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Usuario no autenticado');
    }

    final snap = await _db.collection('users').doc(user.uid).get();

    if (!snap.exists) {
      return {
        'uid': user.uid,
        'email': user.email,
        'rol': 'cliente',
      };
    }

    return {
      'uid': user.uid,
      'email': user.email,
      ...snap.data()!,
    };
  }
}
