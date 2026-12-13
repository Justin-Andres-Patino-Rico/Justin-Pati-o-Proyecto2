enum EstadoObjeto {
  sellado('Sellado'),
  mint('Mint'),
  excelente('Excelente'),
  bueno('Bueno'),
  usado('Usado');

  const EstadoObjeto(this.etiqueta);

  /// Texto que ve el usuario.
  final String etiqueta;

  /// Valor que se guarda en la base de datos.
  String get codigo => name;

  /// Convierte el texto guardado en la base de datos; si no se reconoce, "excelente".
  static EstadoObjeto desde(String? codigo) {
    for (final e in EstadoObjeto.values) {
      if (e.name == codigo) return e;
    }
    return EstadoObjeto.excelente;
  }
}