class Alumno {
  final String nombre;
  final String apellido;
  final DateTime fechaNacimiento;

  const Alumno({
    required this.nombre,
    required this.apellido,
    required this.fechaNacimiento,
  });

  String get nombreCompleto => '$nombre $apellido';

  String get fechaFormateada =>
      '${fechaNacimiento.month.toString().padLeft(2, '0')}/'
      '${fechaNacimiento.day.toString().padLeft(2, '0')}/'
      '${fechaNacimiento.year}';
}
