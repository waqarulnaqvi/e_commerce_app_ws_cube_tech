class AppException implements Exception{
  final String title;
  final String message;

  AppException({required this.title,required this.message});

  @override
  String toString() {
    return 'Something went wrong: $message';
  }
}

class NetworkException extends AppException{
  NetworkException({required String message})
      : super(title: "No Internet Exception", message: message);
}

class ServerException extends AppException{
  ServerException({required String message})
      : super(title: "Server Exception", message: message);
}

class InvalidInputException extends AppException{
  InvalidInputException({required String message})
      : super(title: "Invalid Input Exception", message: message);
}

class UnauthorizedException extends AppException{
  UnauthorizedException({required String message})
      : super(title: "Unauthorized Exception", message: message);
}