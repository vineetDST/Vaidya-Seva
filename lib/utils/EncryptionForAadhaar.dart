import 'package:encrypt/encrypt.dart';

class MyEncryptionDecryption {
  Encrypted DoEncryption() {
    /*
  String key = "iUCsD8FMBbh4IAwo";
  String iv = "aesEncryptionIV!";

  final key1 = Key.fromUtf8(key);
  final iv1 = IV.fromUtf8(iv);
  final encrypter = Encrypter(AES(key1));
  print("Dart Output…!!!");
  print("IV: " + iv1.bytes.toString());
  print("Key: " + key1.bytes.toString());
  final encrypted = encrypter.encrypt("378079098824", iv: iv1);
  print("Encrypted: "+ encrypted.bytes.toString());
  print("Base64: "+encrypted.base64);
  return encrypted;*/

    // 2nd method

    final plainText = '378079098824';
    final key = Key.fromUtf8('iUCsD8FMBbh4IAwo');
    final iv = IV.fromLength(16);

    final encrypter = Encrypter(AES(key));

    final encrypted = encrypter.encrypt(plainText, iv: iv);
    final decrypted = encrypter.decrypt(encrypted, iv: iv);

    print(decrypted);
    print(encrypted.base64);

    return encrypted;
  }
}
