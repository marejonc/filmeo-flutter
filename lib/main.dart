import 'package:filmeo/core/di/injection.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_cubit.dart';
import 'package:filmeo/presentation/routing/routing.dart';
import 'package:filmeo/presentation/styles/theme_variant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:injectable/injectable.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );

  // Configure dependencies for the environment
  // You can change this based on build flavors or command line arguments
  const environment = String.fromEnvironment(
    'ENV',
    defaultValue: Environment.dev,
  );
  configureDependencies(environment: environment);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return HookedBlocConfigProvider(
      injector: () => getIt.get,
      builderCondition: (state) => state != null,
      listenerCondition: (state) => state != null,
      child: const WithRouter(),
    );
  }
}

class WithRouter extends HookWidget {
  const WithRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = useBloc<AuthCubit>(closeOnDispose: false);
    final router = useRef(AppRouter(authCubit));

    useEffect(() {
      // Initialize the authCubit when the widget is built
      authCubit.init();
      return null; // No cleanup needed
    }, [authCubit]);

    return MaterialApp.router(
      title: 'Filmeo',
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppThemeVariants.light().primaryColor,
        ),
        extensions: [AppThemeVariants.light()],
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppThemeVariants.dark().primaryColor,
          brightness: Brightness.dark,
        ),
        extensions: [AppThemeVariants.dark()],
      ),
      themeMode: ThemeMode.system,
      routerConfig: router.value.router,
    );
  }
}
