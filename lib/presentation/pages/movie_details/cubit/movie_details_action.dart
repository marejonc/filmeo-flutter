sealed class MovieDetailsAction {
  const MovieDetailsAction();
}

sealed class MovieDetailsActionWatchlist extends MovieDetailsAction {
  const MovieDetailsActionWatchlist();

  factory MovieDetailsActionWatchlist.fromBool({required bool isInWatchlist}) {
    return isInWatchlist ? const MovieDetailsActionAddedToWatchlist() : const MovieDetailsActionRemovedFromWatchlist();
  }
}

final class MovieDetailsActionAddedToWatchlist extends MovieDetailsActionWatchlist {
  const MovieDetailsActionAddedToWatchlist();
}

final class MovieDetailsActionRemovedFromWatchlist extends MovieDetailsActionWatchlist {
  const MovieDetailsActionRemovedFromWatchlist();
}

final class MovieDetailsActionFavorite extends MovieDetailsAction {
  const MovieDetailsActionFavorite();

  factory MovieDetailsActionFavorite.fromBool({required bool isFavorite}) {
    return isFavorite ? const MovieDetailsActionAddedToFavorites() : const MovieDetailsActionRemovedFromFavorites();
  }
}

final class MovieDetailsActionAddedToFavorites extends MovieDetailsActionFavorite {
  const MovieDetailsActionAddedToFavorites();
}

final class MovieDetailsActionRemovedFromFavorites extends MovieDetailsActionFavorite {
  const MovieDetailsActionRemovedFromFavorites();
}
