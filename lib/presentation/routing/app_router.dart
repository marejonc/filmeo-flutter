import 'package:filmeo/presentation/pages/actor_details/actor_details_page.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_cubit.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_state.dart';
import 'package:filmeo/presentation/pages/auth/sign_in_page.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_page.dart';
import 'package:filmeo/presentation/pages/home/home_page.dart';
import 'package:filmeo/presentation/pages/movie_details/movie_details_page.dart';
import 'package:filmeo/presentation/pages/search/movie_search_page.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/routing/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

class AuthStateNotifier extends ChangeNotifier {
  AuthStateNotifier(this._authCubit) {
    _authCubit.stream.listen((_) {
      notifyListeners();
    });
  }
  final AuthCubit _authCubit;
}

class AppRouter {
  AppRouter(this._authCubit) {
    _authStateNotifier = AuthStateNotifier(_authCubit);

    _router = GoRouter(
      initialLocation: AppRoutes.home,
      redirect: (context, state) {
        final authState = _authCubit.state;
        final isSignInPage = state.matchedLocation == AppRoutes.signIn;

        // If user is not authenticated and not on sign-in page, redirect to sign-in
        if (authState is! AuthenticatedState && !isSignInPage) {
          return AppRoutes.signIn;
        }

        // If user is authenticated and on sign-in page, redirect to home
        if (authState is AuthenticatedState && isSignInPage) {
          return AppRoutes.home;
        }

        // No redirect needed
        return null;
      },
      refreshListenable: _authStateNotifier,
      routes: [
        GoRoute(
          name: RouteNames.signIn,
          path: AppRoutes.signIn,
          builder: (context, state) => const SignInPage(),
        ),
        GoRoute(
          name: RouteNames.home,
          path: AppRoutes.home,
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          name: RouteNames.movieSearch,
          path: AppRoutes.movieSearch,
          builder: (context, state) => const MovieSearchPage(),
        ),
        GoRoute(
          name: RouteNames.categorySearch,
          path: AppRoutes.categorySearch,
          builder: (context, state) {
            final categoryType = state.pathParameters['categoryType'] ?? '';
            final genreName = state.uri.queryParameters['genre'];
            final actorId = state.uri.queryParameters['actorId'];

            return CategorySearchPage(
              categoryType: categoryType,
              genreName: genreName,
              actorId: actorId,
            );
          },
        ),
        GoRoute(
          name: RouteNames.movieDetails,
          path: AppRoutes.movieDetails,
          builder: (context, state) {
            final movieId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
            return MovieDetailsPage(movieId: movieId);
          },
        ),

        GoRoute(
          name: RouteNames.actorDetails,
          path: AppRoutes.actorDetails,
          builder: (context, state) {
            final actorId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
            return ActorDetailsPage(actorId: actorId);
          },
        ),
      ],
    );
  }
  late final GoRouter _router;
  final AuthCubit _authCubit;
  late final AuthStateNotifier _authStateNotifier;

  GoRouter get router => _router;
}
