import 'package:hive/hive.dart';

abstract class ITokenStorage {
  Future<void> saveToken(String token);
  String? getToken();
  Future<void> deleteToken();
  bool hasToken();
}

class TokenStorageImpl implements ITokenStorage {
  static const String _authBox = 'auth_Box';
  static const String _tokenKey = 'accessToken';

  @override
  Future<void> saveToken(String token) async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.put(_tokenKey, token);
  }

  @override
  String? getToken() {
    final tokenBox = Hive.box(_authBox);
    return tokenBox.get(_tokenKey) as String?;
  }

  @override
  Future<void> deleteToken() async {
    final tokenBox = await Hive.openBox(_authBox);
    await tokenBox.delete(_tokenKey);
  }

  @override
  bool hasToken() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }
}
