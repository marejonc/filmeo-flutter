import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @app_title.
  ///
  /// In en, this message translates to:
  /// **'Filmeo'**
  String get app_title;

  /// No description provided for @common_less.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get common_less;

  /// No description provided for @sign_in_page_hi.
  ///
  /// In en, this message translates to:
  /// **'Hi!'**
  String get sign_in_page_hi;

  /// No description provided for @sign_in_page_start_using_the_application.
  ///
  /// In en, this message translates to:
  /// **'Start using the application'**
  String get sign_in_page_start_using_the_application;

  /// No description provided for @sign_in_page_email_or_password_incorrect.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect'**
  String get sign_in_page_email_or_password_incorrect;

  /// No description provided for @sign_in_page_login_field_label.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get sign_in_page_login_field_label;

  /// No description provided for @sign_in_page_password_field_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get sign_in_page_password_field_label;

  /// No description provided for @sign_in_page_error_label.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get sign_in_page_error_label;

  /// No description provided for @sign_in_page_log_in_button.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get sign_in_page_log_in_button;

  /// No description provided for @sign_in_page_email_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get sign_in_page_email_placeholder;

  /// No description provided for @sign_in_page_password_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get sign_in_page_password_placeholder;

  /// No description provided for @discover_browse_by_tags.
  ///
  /// In en, this message translates to:
  /// **'Browse by tags'**
  String get discover_browse_by_tags;

  /// No description provided for @discover_top_rated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get discover_top_rated;

  /// No description provided for @discover_now_playing.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get discover_now_playing;

  /// No description provided for @discover_upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get discover_upcoming;

  /// No description provided for @discover_my_watchlist.
  ///
  /// In en, this message translates to:
  /// **'My watchlist'**
  String get discover_my_watchlist;

  /// No description provided for @discover_popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get discover_popular;

  /// No description provided for @discover_favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get discover_favorite;

  /// No description provided for @discover_discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover_discover;

  /// No description provided for @discover_view_all.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get discover_view_all;

  /// No description provided for @error_failed_to_load_movies.
  ///
  /// In en, this message translates to:
  /// **'Failed to load movies'**
  String get error_failed_to_load_movies;

  /// No description provided for @error_no_movies_found.
  ///
  /// In en, this message translates to:
  /// **'No movies found'**
  String get error_no_movies_found;

  /// No description provided for @tag_action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get tag_action;

  /// No description provided for @tag_adventure.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get tag_adventure;

  /// No description provided for @tag_animation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get tag_animation;

  /// No description provided for @tag_comedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get tag_comedy;

  /// No description provided for @tag_crime.
  ///
  /// In en, this message translates to:
  /// **'Crime'**
  String get tag_crime;

  /// No description provided for @tag_documentary.
  ///
  /// In en, this message translates to:
  /// **'Documentary'**
  String get tag_documentary;

  /// No description provided for @tag_drama.
  ///
  /// In en, this message translates to:
  /// **'Drama'**
  String get tag_drama;

  /// No description provided for @tag_family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get tag_family;

  /// No description provided for @tag_fantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get tag_fantasy;

  /// No description provided for @tag_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tag_history;

  /// No description provided for @tag_horror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get tag_horror;

  /// No description provided for @tag_music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get tag_music;

  /// No description provided for @tag_romance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get tag_romance;

  /// No description provided for @tag_science_fiction.
  ///
  /// In en, this message translates to:
  /// **'Science Fiction'**
  String get tag_science_fiction;

  /// No description provided for @tag_tv_movie.
  ///
  /// In en, this message translates to:
  /// **'TV Movie'**
  String get tag_tv_movie;

  /// No description provided for @tag_thriller.
  ///
  /// In en, this message translates to:
  /// **'Thriller'**
  String get tag_thriller;

  /// No description provided for @tag_war.
  ///
  /// In en, this message translates to:
  /// **'War'**
  String get tag_war;

  /// No description provided for @tag_western.
  ///
  /// In en, this message translates to:
  /// **'Western'**
  String get tag_western;

  /// No description provided for @search_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search_search;

  /// No description provided for @search_type_something_to_search.
  ///
  /// In en, this message translates to:
  /// **'Type something to search'**
  String get search_type_something_to_search;

  /// No description provided for @search_no_results_found.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get search_no_results_found;

  /// No description provided for @search_something_went_wrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get search_something_went_wrong;

  /// No description provided for @search_please_try_again.
  ///
  /// In en, this message translates to:
  /// **'Please try again'**
  String get search_please_try_again;

  /// No description provided for @search_failed.
  ///
  /// In en, this message translates to:
  /// **'Search failed'**
  String get search_failed;

  /// No description provided for @movie_details_director.
  ///
  /// In en, this message translates to:
  /// **'Director'**
  String get movie_details_director;

  /// No description provided for @movie_details_writers.
  ///
  /// In en, this message translates to:
  /// **'Writers'**
  String get movie_details_writers;

  /// No description provided for @movie_details_production.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get movie_details_production;

  /// No description provided for @movie_details_distributor.
  ///
  /// In en, this message translates to:
  /// **'Distributor'**
  String get movie_details_distributor;

  /// No description provided for @movie_details_release_date.
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get movie_details_release_date;

  /// No description provided for @movie_details_original_language.
  ///
  /// In en, this message translates to:
  /// **'Original Language'**
  String get movie_details_original_language;

  /// No description provided for @movie_details_budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get movie_details_budget;

  /// No description provided for @movie_details_cast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get movie_details_cast;

  /// No description provided for @movie_details_similar_movies.
  ///
  /// In en, this message translates to:
  /// **'Similar movies'**
  String get movie_details_similar_movies;

  /// No description provided for @movie_details_votes.
  ///
  /// In en, this message translates to:
  /// **'votes'**
  String get movie_details_votes;

  /// No description provided for @movie_details_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get movie_details_more;

  /// No description provided for @movie_details_ratings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get movie_details_ratings;

  /// No description provided for @movie_details_rate_this_movie.
  ///
  /// In en, this message translates to:
  /// **'Rate this movie!'**
  String get movie_details_rate_this_movie;

  /// No description provided for @movie_details_popularity.
  ///
  /// In en, this message translates to:
  /// **'Popularity'**
  String get movie_details_popularity;

  /// No description provided for @movie_details_save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get movie_details_save_changes;

  /// No description provided for @movie_details_my_vote.
  ///
  /// In en, this message translates to:
  /// **'My vote'**
  String get movie_details_my_vote;

  /// No description provided for @movie_details_change_rate.
  ///
  /// In en, this message translates to:
  /// **'Change rate'**
  String get movie_details_change_rate;

  /// No description provided for @movie_details_added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Movie has been added to your favorites.'**
  String get movie_details_added_to_favorites;

  /// No description provided for @movie_details_removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'Movie has been removed from your favorites.'**
  String get movie_details_removed_from_favorites;

  /// No description provided for @movie_details_added_to_watchlist.
  ///
  /// In en, this message translates to:
  /// **'Movie has been added to your watchlist.'**
  String get movie_details_added_to_watchlist;

  /// No description provided for @movie_details_removed_from_watchlist.
  ///
  /// In en, this message translates to:
  /// **'Movie has been removed from your watchlist.'**
  String get movie_details_removed_from_watchlist;

  /// No description provided for @actor_details_date_of_birth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get actor_details_date_of_birth;

  /// No description provided for @actor_details_place_of_birth.
  ///
  /// In en, this message translates to:
  /// **'Place of birth'**
  String get actor_details_place_of_birth;

  /// No description provided for @actor_details_known_for.
  ///
  /// In en, this message translates to:
  /// **'Known for'**
  String get actor_details_known_for;

  /// No description provided for @actor_details_photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get actor_details_photos;

  /// No description provided for @actor_details_view_all.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get actor_details_view_all;

  /// No description provided for @actor_details_popularity.
  ///
  /// In en, this message translates to:
  /// **'Popularity'**
  String get actor_details_popularity;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
