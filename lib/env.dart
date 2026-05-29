import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {

  @EnviedField(varName : 'API_KEY_NINJA')
  static const String apiKeyPets = _Env.apiKeyPets;

}


