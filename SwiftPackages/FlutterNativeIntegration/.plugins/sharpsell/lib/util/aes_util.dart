import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:encrypter_plus/encrypter_plus.dart' as encryptor;
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

class AESUtil {

  AESUtil();

  String decrypt(String base64EncryptedData, {bool useSubdomainKey = false}) {
    // Decode Base64-encoded encrypted data
    final encryptedBytes = base64Decode(base64EncryptedData);

    // Extract IV (assuming first 16 bytes are the IV)
    final iv = encryptor.IV(encryptedBytes.sublist(0, 16));

    // Extract encrypted content (remaining bytes)
    final encryptedContent = encryptedBytes.sublist(16);

    // Create AES key
    final key = encryptor.Key.fromUtf8(useSubdomainKey ? generateKeyWithSubdomain() : generateKeyWithUserId());

    // Initialize AES decryption in CBC mode
    final encrypter = encryptor.Encrypter(encryptor.AES(key, mode: encryptor.AESMode.cbc));

    // Decrypt and return plaintext
    final decrypted = encrypter.decrypt(
      encryptor.Encrypted(encryptedContent),
      iv: iv,
    );

    return decrypted;
  }

  String generateKeyWithUserId() {
    String? key = SharpsellPreference().getLoginNewData()?.user.id;
    if(key != null){
      key = key.replaceRange(11, 24, 'SHARPSELL');
    }else{
      key = "";
    }

    return key;
  }

  String generateKeyWithSubdomain() {
    final Uri uri = Uri.parse(SharpsellPreference().getConfig()!.baseUrl);

    String? host = uri.host;
    final List<String> parts = host.split('.');

    final String subdomain = parts.first;
    final bytes1 = utf8.encode(subdomain);
    String? key = sha256.convert(bytes1).toString();

    if (key != null) {
      key = key.replaceRange(11, 20, 'SHARPSELL').substring(0, 32);
    } else {
      key = "";
    }

    return key;
  }

  String encrypt(String data, {bool useSubdomainKey = false}) {
    // Create AES key
    final key = encryptor.Key.fromUtf8(useSubdomainKey ? generateKeyWithSubdomain() : generateKeyWithUserId());

    // Create initialization vector (IV)
    final iv = encryptor.IV.fromSecureRandom(16);

    // Create an encrypter with the key
    final encrypter = encryptor.Encrypter(encryptor.AES(key, mode: encryptor.AESMode.cbc));

    // Encrypt the text
    final encrypted = encrypter.encrypt(data, iv: iv);

    // Return a base64 encoded string of IV + encrypted bytes for storage/transmission
    final combinedData = iv.bytes + encrypted.bytes;
    return base64.encode(combinedData);
  }
}
