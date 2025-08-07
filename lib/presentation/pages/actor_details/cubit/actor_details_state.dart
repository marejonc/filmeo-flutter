import 'package:equatable/equatable.dart';
import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';

sealed class ActorDetailsState extends Equatable {
  const ActorDetailsState();

  @override
  List<Object?> get props => [];
}

final class ActorDetailsInitialState extends ActorDetailsState {
  const ActorDetailsInitialState();
}

final class ActorDetailsLoadingState extends ActorDetailsState {
  const ActorDetailsLoadingState();
}

final class ActorDetailsLoadedState extends ActorDetailsState {
  const ActorDetailsLoadedState({
    required this.actor,
    required this.knownMovies,
    required this.photoUrls,
  });

  final Actor actor;
  final List<Movie> knownMovies;
  final List<String> photoUrls;

  ActorDetailsLoadedState copyWith({
    Actor? actor,
    List<Movie>? knownMovies,
    List<String>? photoUrls,
  }) {
    return ActorDetailsLoadedState(
      actor: actor ?? this.actor,
      knownMovies: knownMovies ?? this.knownMovies,
      photoUrls: photoUrls ?? this.photoUrls,
    );
  }

  @override
  List<Object?> get props => [actor, knownMovies, photoUrls];
}

final class ActorDetailsErrorState extends ActorDetailsState {
  const ActorDetailsErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
