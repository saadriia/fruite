
class CustomException implements Exception {
  final String message;
  //final int? code;

  CustomException({required this.message} );

  @override
  String toString() {
    return message;
  }
}