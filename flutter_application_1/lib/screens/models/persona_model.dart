class Persona {
  int? id;
  String nombre;
  String rol;
  String cargo;
  double pago;
  int diasTrabajados;
  String tarea;
  DateTime fechaIngreso;
  String telefono;
  String? imagePath;
  int asistencia;

  Persona({
    this.id,
    required this.nombre,
    required this.rol,
    required this.cargo,
    required this.pago,
    required this.diasTrabajados,
    required this.tarea,
    required this.fechaIngreso,
    required this.telefono,
    this.imagePath,
    required this.asistencia,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'rol': rol,
      'cargo': cargo,
      'pago': pago,
      'diasTrabajados': diasTrabajados,
      'tarea': tarea,
      'fechaIngreso': fechaIngreso.millisecondsSinceEpoch,
      'telefono': telefono,
      'imagePath': imagePath,
      'asistencia': asistencia,
    };
  }

  factory Persona.fromMap(Map<String, dynamic> map) {
    return Persona(
      id: map['id'],
      nombre: map['nombre'],
      rol: map['rol'],
      cargo: map['cargo'],
      pago: map['pago'],
      diasTrabajados: map['diasTrabajados'],
      tarea: map['tarea'],
      fechaIngreso: DateTime.fromMillisecondsSinceEpoch(map['fechaIngreso']),
      telefono: map['telefono'],
      imagePath: map['imagePath'],
      asistencia: map['asistencia'],
    );
  }
}
