class Cita {
  int? IDCITA;
  String LUGAR;
  String FECHA;
  String HORA;
  String ANOTACIONES;
  int IDPERSONA;

  Cita({
    this.IDCITA,
    required this.LUGAR,
    required this.FECHA,
    required this.HORA,
    required this.ANOTACIONES,
    required this.IDPERSONA,
  });

  Map<String, dynamic> toJSON() {
    return {
      "IDCITA": IDCITA,
      "LUGAR": LUGAR,
      "FECHA": FECHA,
      "HORA": HORA,
      "ANOTACIONES": ANOTACIONES,
      "IDPERSONA": IDPERSONA,
    };
  }

  factory Cita.fromMap(Map<String, dynamic> map) {
    return Cita(
      IDCITA: map['IDCITA'],
      LUGAR: map['LUGAR'],
      FECHA: map['FECHA'],
      HORA: map['HORA'],
      ANOTACIONES: map['ANOTACIONES'],
      IDPERSONA: map['IDPERSONA'],
    );
  }
}
