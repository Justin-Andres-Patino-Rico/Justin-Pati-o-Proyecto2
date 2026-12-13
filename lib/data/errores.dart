/// Error producido cuando los datos introducidos no cumplen las reglas de la aplicación.
class ErrorValidacion implements Exception {
  const ErrorValidacion(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}