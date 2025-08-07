import 'package:filmeo/core/di/injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit()
void configureDependencies({String environment = Environment.prod}) => getIt.init(environment: environment);

// Helper method to reset dependencies (useful for testing)
void resetDependencies() {
  getIt.reset();
}
