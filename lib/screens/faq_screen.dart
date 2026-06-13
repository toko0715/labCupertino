import 'package:flutter/cupertino.dart';
import '../constants.dart';

class _FaqItem {
  final String question;
  final String answer;
  const _FaqItem(this.question, this.answer);
}

const _faqs = [
  _FaqItem(
    '¿Cómo registro un nuevo alumno?',
    'Ve al menú principal → "Registrar Alumno". Completa nombre, apellido y fecha de nacimiento, luego pulsa "Registrar Alumno".',
  ),
  _FaqItem(
    '¿Los datos se guardan permanentemente?',
    'No. Esta app es un lab de navegación. Los datos se mantienen solo durante la sesión activa y se borran al cerrar sesión o reiniciar.',
  ),
  _FaqItem(
    '¿Cómo veo todos los alumnos?',
    'Ve al menú principal → "Listar Alumnos" para ver todos los alumnos registrados en la sesión actual.',
  ),
  _FaqItem(
    '¿Puedo editar mi perfil?',
    'No. El perfil es de solo lectura en esta versión del lab.',
  ),
  _FaqItem(
    '¿Qué pasa al cerrar sesión?',
    'Se borran todos los datos de la sesión actual, incluyendo los alumnos registrados. Deberás iniciar sesión nuevamente.',
  ),
  _FaqItem(
    '¿Cuáles son las credenciales?',
    'Usuario: jheremy, Contraseña: 12345',
  ),
];

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});
  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int? _openIndex;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: '',
        middle: Text('Preguntas Frecuentes'),
        backgroundColor: kCard,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: [
              // ── Header ────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kLine),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color:
                            CupertinoColors.systemPink.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        CupertinoIcons.doc_richtext,
                        color: CupertinoColors.systemPink,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Centro de ayuda',
                          style: TextStyle(
                            color: CupertinoColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Respuestas a dudas comunes',
                          style: TextStyle(color: kSec, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── Preguntas acordeón ────────────────────────────────
              ..._faqs.asMap().entries.map((e) {
                final i = e.key;
                final item = e.value;
                final isOpen = _openIndex == i;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _openIndex = isOpen ? null : i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: kCard,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isOpen
                              ? kAccent.withValues(alpha: 0.35)
                              : kLine,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${(i + 1).toString().padLeft(2, '0')} ',
                                style: const TextStyle(
                                    color: kAccent,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                              ),
                              Expanded(
                                child: Text(
                                  item.question,
                                  style: TextStyle(
                                    color: isOpen
                                        ? kAccent
                                        : CupertinoColors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                isOpen
                                    ? CupertinoIcons.minus
                                    : CupertinoIcons.plus,
                                color: kSec,
                                size: 16,
                              ),
                            ],
                          ),
                          if (isOpen) ...[
                            const SizedBox(height: 10),
                            Text(
                              item.answer,
                              style: const TextStyle(
                                color: kSec,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
