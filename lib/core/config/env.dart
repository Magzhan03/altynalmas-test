import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'API_URL', obfuscate: true)
  static final String apiUrl = _Env.apiUrl;

  @EnviedField(varName: 'BASIC_AUTH_USERNAME', obfuscate: true)
  static final String basicAuthUsername = _Env.basicAuthUsername;

  @EnviedField(varName: 'BASIC_AUTH_PASSWORD', obfuscate: true)
  static final String basicAuthPassword = _Env.basicAuthPassword;
}