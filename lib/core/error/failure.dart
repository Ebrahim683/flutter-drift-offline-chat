abstract class Failure {
  final String message;
  Failure(this.message);

  @override
  String toString() => message;
}

class ApiFailure extends Failure {
  ApiFailure(super.message);
}

class UnknownFailure extends Failure {
  UnknownFailure(super.message);
}