import 'dart:convert';
import 'package:crypto/crypto.dart';

class PasswordHelper {
  PasswordHelper._();

  static String hash(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  static bool verify(String password, String hashedPassword) {
    return hash(password) == hashedPassword;
  }
}
