import 'package:flutter/cupertino.dart';
import '../constants.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _login() {
    if (_userCtrl.text.trim() == 'jheremy' && _passCtrl.text == '12345') {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() => _error = 'Credenciales incorrectas');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      child: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom,
            child: Column(
              children: [
                // ── Logo ──────────────────────────────────────────────
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: kCard,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                              color: kAccent.withValues(alpha: 0.35), width: 1.5),
                        ),
                        child: const Center(
                          child: Text('🎓', style: TextStyle(fontSize: 34)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'EduApp',
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Sistema de Gestión Escolar',
                        style: TextStyle(color: kAccent, fontSize: 13),
                      ),
                    ],
                  ),
                ),

                // ── Card de login ──────────────────────────────────────
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: kCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: kLine),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Iniciar sesión',
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'Ingresa tus credenciales para continuar',
                        style: TextStyle(color: kSec, fontSize: 12),
                      ),
                      const SizedBox(height: 18),

                      // Usuario
                      CupertinoTextField(
                        controller: _userCtrl,
                        placeholder: 'Usuario',
                        placeholderStyle: const TextStyle(color: kSec),
                        style: const TextStyle(color: CupertinoColors.white),
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 12),
                          child: Icon(CupertinoIcons.person,
                              color: kSec, size: 18),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF13132A),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: kLine),
                        ),
                        onChanged: (_) => setState(() => _error = null),
                      ),
                      const SizedBox(height: 10),

                      // Contraseña
                      CupertinoTextField(
                        controller: _passCtrl,
                        placeholder: 'Contraseña',
                        obscureText: _obscure,
                        placeholderStyle: const TextStyle(color: kSec),
                        style: const TextStyle(color: CupertinoColors.white),
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 12),
                          child: Icon(CupertinoIcons.lock,
                              color: kSec, size: 18),
                        ),
                        suffix: CupertinoButton(
                          padding: const EdgeInsets.only(right: 12),
                          onPressed: () =>
                              setState(() => _obscure = !_obscure),
                          child: Icon(
                            _obscure
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                            color: kSec,
                            size: 18,
                          ),
                        ),
                        suffixMode: OverlayVisibilityMode.always,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF13132A),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: kLine),
                        ),
                        onChanged: (_) => setState(() => _error = null),
                        onSubmitted: (_) => _login(),
                      ),

                      if (_error != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _error!,
                          style: const TextStyle(
                              color: CupertinoColors.systemRed, fontSize: 12),
                        ),
                      ],
                      const SizedBox(height: 18),

                      // Botón Ingresar
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          color: kAccent,
                          borderRadius: BorderRadius.circular(10),
                          onPressed: _login,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(CupertinoIcons.arrow_right,
                                  color: CupertinoColors.black, size: 16),
                              SizedBox(width: 8),
                              Text(
                                'Ingresar',
                                style: TextStyle(
                                  color: CupertinoColors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Center(
                        child: Text(
                          'usuario: jheremy  ·  contraseña: 12345',
                          style: TextStyle(color: kSec, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
