class Jugador {
  String? id;
  String nombre;
  String nombreCompleto;
  String descripcion;
  int dorsal;
  String posicion;
  int edad;
  String club;
  String imagen;

  Jugador({
    this.id,
    required this.nombre,
    required this.nombreCompleto,
    required this.descripcion,
    required this.dorsal,
    required this.posicion,
    required this.edad,
    required this.club,
    required this.imagen,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'nombreCompleto': nombreCompleto,
      'descripcion': descripcion,
      'dorsal': dorsal,
      'posicion': posicion,
      'edad': edad,
      'club': club,
      'imagen': imagen,
    };
  }

  factory Jugador.fromMap(String id, Map<String, dynamic> map) {
    return Jugador(
      id: id,
      nombre: map['nombre'] ?? '',
      nombreCompleto: map['nombreCompleto'] ?? '',
      descripcion: map['descripcion'] ?? '',
      dorsal: (map['dorsal'] as num?)?.toInt() ?? 0,
      posicion: map['posicion'] ?? '',
      edad: (map['edad'] as num?)?.toInt() ?? 0,
      club: map['club'] ?? '',
      imagen: map['imagen'] ?? '',
    );
  }
}