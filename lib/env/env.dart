import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
final class Env {
  @EnviedField(varName: 'API_URL', obfuscate: false)
  static final String apiUrl = _Env.apiUrl;
}
