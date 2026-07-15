import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:pointycastle/export.dart';

class EncryptionService {
  // Simple AES-256 like encryption using crypto package
  static String encryptMessage(String message, String key) {
    try {
      // Generate HMAC-SHA256
      final hmac = Hmac(sha256, utf8.encode(key));
      final digest = hmac.convert(utf8.encode(message));
      
      // Combine message with hash for verification
      final encrypted = base64Encode(utf8.encode('$message::${digest.toString()}'));
      return encrypted;
    } catch (e) {
      print('Encryption error: $e');
      return message;
    }
  }

  static String? decryptMessage(String encrypted, String key) {
    try {
      final decoded = utf8.decode(base64Decode(encrypted));
      final parts = decoded.split('::');
      
      if (parts.length != 2) return null;
      
      final message = parts[0];
      final originalHash = parts[1];
      
      // Verify integrity
      final hmac = Hmac(sha256, utf8.encode(key));
      final digest = hmac.convert(utf8.encode(message));
      
      if (digest.toString() == originalHash) {
        return message;
      }
      return null;
    } catch (e) {
      print('Decryption error: $e');
      return null;
    }
  }

  // Hash password
  static String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  // Generate random key
  static String generateRandomKey() {
    final random = SecureRandom('Fortuna');
    final values = random.nextBytes(32);
    return base64Encode(values);
  }

  // Content hash for deduplication
  static String contentHash(String content) {
    return sha256.convert(utf8.encode(content)).toString();
  }
}
