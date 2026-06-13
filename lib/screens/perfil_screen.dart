import 'package:flutter/cupertino.dart';
import '../constants.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: '',
        middle: Text('Perfil'),
        backgroundColor: kCard,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 32),

              // ── Avatar ───────────────────────────────────────────
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kCard,
                  border: Border.all(color: kAccent, width: 2.5),
                ),
                child: const Icon(
                  CupertinoIcons.person_fill,
                  color: kAccent,
                  size: 42,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Jheremy Delgado',
                style: TextStyle(
                  color: CupertinoColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: kAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kAccent.withValues(alpha: 0.4)),
                ),
                child: const Text(
                  'Docente',
                  style: TextStyle(color: kAccent, fontSize: 12),
                ),
              ),
              const SizedBox(height: 28),

              // ── Información personal ──────────────────────────────
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: kLine),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Información personal',
                      style: TextStyle(color: kSec, fontSize: 11),
                    ),
                    const SizedBox(height: 16),
                    _infoRow(CupertinoIcons.book_fill, 'Nombre', 'Jheremy'),
                    _divider(),
                    _infoRow(
                        CupertinoIcons.person, 'Apellido', 'Delgado'),
                    _divider(),
                    _infoRow(CupertinoIcons.at, 'Correo',
                        'jheremy.delgado@escuela.edu'),
                    _divider(),
                    _infoRow(CupertinoIcons.triangle, 'Área',
                        'Ciencias y Tecnología'),
                    _divider(),
                    _infoRow(
                        CupertinoIcons.calendar, 'Ingreso', '2018'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() =>
      Container(height: 1, margin: const EdgeInsets.symmetric(vertical: 10), color: kLine);

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: kSec, size: 17),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(color: kSec, fontSize: 10)),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }
}
