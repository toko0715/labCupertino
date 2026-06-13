import 'package:flutter/cupertino.dart';
import '../constants.dart';
import '../models/alumno.dart';

class AlumnosScreen extends StatelessWidget {
  final List<Alumno> alumnos;
  const AlumnosScreen({super.key, required this.alumnos});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      navigationBar: CupertinoNavigationBar(
        previousPageTitle: '',
        middle: Text('Alumnos (${alumnos.length})'),
        backgroundColor: kCard,
      ),
      child: SafeArea(
        child: alumnos.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.person_2, color: kSec, size: 48),
                    SizedBox(height: 12),
                    Text(
                      'No hay alumnos registrados',
                      style: TextStyle(color: kSec, fontSize: 15),
                    ),
                  ],
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: alumnos.length,
                separatorBuilder: (context, _) => const SizedBox(height: 8),
                itemBuilder: (ctx, i) {
                  final a = alumnos[i];
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: kCard,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: kLine),
                    ),
                    child: Row(
                      children: [
                        // Avatar con inicial
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: kAccent.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              a.nombre[0].toUpperCase(),
                              style: const TextStyle(
                                color: kAccent,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                a.nombreCompleto,
                                style: const TextStyle(
                                  color: CupertinoColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Nac: ${a.fechaFormateada}',
                                style: const TextStyle(
                                    color: kSec, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: kAccent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '#${i + 1}',
                            style: const TextStyle(
                              color: kAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
