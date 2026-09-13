import 'package:flutter/material.dart';
import '../main.dart';
import '../shared_prefs/shared_prefs.dart';
import 'tela_login.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _verificarLogin();
  }

  Future<void> _verificarLogin() async {
    // Aguarda 3 segundos para o usuario visualizar a splash
    await Future.delayed(const Duration(seconds: 3));

    final bool logado = await SharedPrefs().getUserStatus();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            logado ? const NavegacaoPrincipal() : const TelaLogin(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E00C8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icone principal
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.kitchen,
                size: 70,
                color: Color(0xFF1E00C8),
              ),
            ),
            const SizedBox(height: 24),

            // Nome do app
            const Text(
              'DESPENSA\nINTELIGENTE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 48),

            // Indicador de carregamento
            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
