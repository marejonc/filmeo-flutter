import 'package:injectable/injectable.dart';

abstract class ConfigService {
  String get apiUrl;
  String get appName;
}

@injectable
@Environment('dev')
class DevConfigService implements ConfigService {
  @override
  String get apiUrl => 'https://dev-api.filmeo.com';

  @override
  String get appName => 'Filmeo Dev';
}

@injectable
@Environment('prod')
class ProdConfigService implements ConfigService {
  @override
  String get apiUrl => 'https://api.filmeo.com';

  @override
  String get appName => 'Filmeo';
}

@injectable
@Environment('test')
class TestConfigService implements ConfigService {
  @override
  String get apiUrl => 'https://test-api.filmeo.com';

  @override
  String get appName => 'Filmeo Test';
}
