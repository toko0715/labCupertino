import 'package:flutter/cupertino.dart';
import '../constants.dart';
import '../models/alumno.dart';

class RegistrarScreen extends StatefulWidget {
  final void Function(Alumno) onAdd;
  const RegistrarScreen({super.key, required this.onAdd});

  @override
  State<RegistrarScreen> createState() => _RegistrarScreenState();
}

class _RegistrarScreenState extends State<RegistrarScreen> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  DateTime? _fecha;
  String? _nombreError;
  String? _apellidoError;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    super.dispose();
  }

  void _pickDate() {
    var temp = _fecha ?? DateTime(2010, 1, 1);

    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => Container(
        height: 340,
        decoration: const BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              // Toolbar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: kLine)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      child: const Text('Cancelar',
                          style: TextStyle(color: kSec)),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                    const Text('Fecha de nacimiento',
                        style: TextStyle(
                            color: CupertinoColors.white,
                            fontWeight: FontWeight.w600)),
                    CupertinoButton(
                      child: const Text('Listo',
                          style: TextStyle(color: kAccent)),
                      onPressed: () {
                        Navigator.pop(ctx);
                        if (mounted) setState(() => _fecha = temp);
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: temp,
                  maximumDate: DateTime.now(),
                  minimumDate: DateTime(1900),
                  backgroundColor: kCard,
                  onDateTimeChanged: (d) => temp = d,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _validate() {
    setState(() {
      _nombreError = _nombreCtrl.text.trim().isEmpty
          ? 'El nombre es requerido'
          : null;
      _apellidoError = _apellidoCtrl.text.trim().isEmpty
          ? 'El apellido es requerido'
          : null;
    });
    if (_fecha == null) {
      showCupertinoDialog<void>(
        context: context,
        builder: (ctx) => CupertinoAlertDialog(
          title: const Text('Campo requerido'),
          content: const Text('Selecciona la fecha de nacimiento'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(ctx),
            ),
          ],
        ),
      );
      return false;
    }
    return _nombreError == null && _apellidoError == null;
  }

  void _submit() {
    if (!_validate()) return;
    widget.onAdd(Alumno(
      nombre: _nombreCtrl.text.trim(),
      apellido: _apellidoCtrl.text.trim(),
      fechaNacimiento: _fecha!,
    ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: kBg,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: '',
        middle: Text('Registrar Alumno'),
        backgroundColor: kCard,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ────────────────────────────────────────────
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemIndigo.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      CupertinoIcons.person_add_solid,
                      color: CupertinoColors.systemIndigo,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nuevo alumno',
                        style: TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Completa los datos del formulario',
                        style: TextStyle(color: kSec, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ── Formulario ────────────────────────────────────────
              Container(
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kLine),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre
                    CupertinoTextField(
                      controller: _nombreCtrl,
                      placeholder: 'Nombre',
                      placeholderStyle: const TextStyle(color: kSec),
                      style:
                          const TextStyle(color: CupertinoColors.white),
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 14),
                        child: Icon(CupertinoIcons.person,
                            color: kSec, size: 18),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 8),
                      decoration: const BoxDecoration(),
                      onChanged: (_) =>
                          setState(() => _nombreError = null),
                    ),
                    if (_nombreError != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 50, bottom: 4),
                        child: Text(
                          _nombreError!,
                          style: const TextStyle(
                              color: CupertinoColors.systemRed,
                              fontSize: 11),
                        ),
                      ),
                    Container(height: 1, color: kLine),

                    // Apellido
                    CupertinoTextField(
                      controller: _apellidoCtrl,
                      placeholder: 'Apellido',
                      placeholderStyle: const TextStyle(color: kSec),
                      style:
                          const TextStyle(color: CupertinoColors.white),
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 14),
                        child: Icon(CupertinoIcons.book_fill,
                            color: kSec, size: 18),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 8),
                      decoration: const BoxDecoration(),
                      onChanged: (_) =>
                          setState(() => _apellidoError = null),
                    ),
                    if (_apellidoError != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 50, bottom: 4),
                        child: Text(
                          _apellidoError!,
                          style: const TextStyle(
                              color: CupertinoColors.systemRed,
                              fontSize: 11),
                        ),
                      ),
                    Container(height: 1, color: kLine),

                    // Fecha de nacimiento
                    GestureDetector(
                      onTap: _pickDate,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        child: Row(
                          children: [
                            const Icon(CupertinoIcons.calendar,
                                color: kSec, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Text('Fecha de nacimiento',
                                      style: TextStyle(
                                          color: kSec, fontSize: 10)),
                                  const SizedBox(height: 2),
                                  Text(
                                    _fecha != null
                                        ? _formatDate(_fecha!)
                                        : 'Seleccionar fecha',
                                    style: TextStyle(
                                      color: _fecha != null
                                          ? CupertinoColors.white
                                          : kSec,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(CupertinoIcons.chevron_right,
                                color: kSec, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── Botón Registrar ───────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: kCard,
                  borderRadius: BorderRadius.circular(10),
                  onPressed: _submit,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.checkmark,
                          color: kAccent, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Registrar Alumno',
                        style: TextStyle(
                          color: kAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // ── Botón Cancelar ────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: kCard,
                  borderRadius: BorderRadius.circular(10),
                  onPressed: () => Navigator.pop(context),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.xmark,
                          color: kSec, size: 14),
                      SizedBox(width: 8),
                      Text(
                        'Cancelar',
                        style: TextStyle(color: kSec, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime d) =>
      '${d.month.toString().padLeft(2, '0')}/'
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.year}';
}
