/// Application route paths and names
class AppRoutes {
  // Prevent instantiation
  AppRoutes._();

  // Home page
  static const String home = '/';

  // Auth pages
  static const String signIn = '/sign-in';

  // Search pages
  static const String movieSearch = '/search';
  static const String categorySearch = '/search-category/:categoryType';

  // Movie details page
  static const String movieDetails = '/movies/:id';

  // Actor details page
  static const String actorDetails = '/actors/:id';

  // You can add more route constants here as your app grows
  // static const String profile = '/profile';
  // static const String settings = '/settings';
}
