import 'package:flutter/cupertino.dart';
import '../constants.dart';
import '../models/alumno.dart';
import 'login_screen.dart';
import 'perfil_screen.dart';
import 'registrar_screen.dart';
import 'alumnos_screen.dart';
import 'faq_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Alumno> _alumnos = [];

  void _addAlumno(Alumno a) => setState(() => _alumnos.add(a));

  void _confirmLogout() {
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que quieres salir?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(ctx),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Salir'),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushReplacement(
                context,
                CupertinoPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hola, Jheremy 🔥',
                        style: TextStyle(color: kSec, fontSize: 13),
                      ),
                      Text(
                        'Panel Principal',
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: _confirmLogout,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: kCard,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: kLine),
                      ),
                      child: const Icon(
                        CupertinoIcons.square_arrow_right,
                        color: kAccent,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ── Stats ─────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kLine),
                ),
                child: Row(
                  children: [
                    _stat('${_alumnos.length}', 'Alumnos'),
                    _vLine(),
                    _stat('1', 'Docente'),
                    _vLine(),
                    _stat('2025', 'Año'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Sección accesos rápidos ───────────────────────────
              const Padding(
                padding: EdgeInsets.only(left: 2, bottom: 10),
                child: Text(
                  'ACCESOS RÁPIDOS',
                  style: TextStyle(
                    color: kSec,
                    fontSize: 11,
                    letterSpacing: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              _menuItem(
                icon: CupertinoIcons.person_fill,
                iconColor: CupertinoColors.systemOrange,
                label: 'Perfil',
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (_) => const PerfilScreen()),
                ),
              ),
              const SizedBox(height: 8),
              _menuItem(
                icon: CupertinoIcons.person_add_solid,
                iconColor: CupertinoColors.systemIndigo,
                label: 'Registrar Alumno',
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) =>
                        RegistrarScreen(onAdd: _addAlumno),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _menuItem(
                icon: CupertinoIcons.person_2_fill,
                iconColor: CupertinoColors.systemBlue,
                label: 'Listar Alumnos',
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => AlumnosScreen(alumnos: _alumnos),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _menuItem(
                icon: CupertinoIcons.doc_richtext,
                iconColor: CupertinoColors.systemPink,
                label: 'Preguntas Frecuentes',
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (_) => const FaqScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: kSec, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _vLine() => Container(
        width: 1,
        height: 38,
        color: kLine,
      );

  Widget _menuItem({
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kLine),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                    color: CupertinoColors.white, fontSize: 15),
              ),
            ),
            const Icon(CupertinoIcons.chevron_right,
                color: kSec, size: 16),
          ],
        ),
      ),
    );
  }
}
