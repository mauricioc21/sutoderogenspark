import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'tickets/tickets_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();

  bool _isLoading = true;
  String _rol = 'cliente';
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      final rol = await _authService.getUserRol();

      if (!mounted) return;

      setState(() {
        _rol = rol ?? 'cliente';
      });
    } catch (e) {
      if (!mounted) return;

      // ⚠️ FALLBACK SEGURO
      setState(() {
        _rol = 'cliente';
        _error = null;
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
            'Error inicializando la app:\n$_error',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // 🔐 El backend ya filtra por rol
    // El frontend SOLO navega
    switch (_rol) {
      case 'admin':
      case 'coordinador':
      case 'maestro':
      case 'cliente':
      default:
        return const TicketsScreen();
    }
  }
}
