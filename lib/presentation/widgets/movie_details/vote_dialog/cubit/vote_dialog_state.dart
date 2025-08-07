import 'package:equatable/equatable.dart';

final class VoteDialogState extends Equatable {
  const VoteDialogState({
    this.movieId = 0,
    this.userRating = 0.0,
    this.initialUserRating = 0.0,
    this.hasExistingRating = false,
    this.isRating = false,
  });

  final int movieId;
  final bool isRating;
  final double userRating;
  final double initialUserRating;
  final bool hasExistingRating;

  bool get canBeSaved => isRating && userRating > 0.0 && userRating != initialUserRating;

  VoteDialogState copyWith({
    int? movieId,
    double? userRating,
    double? initialUserRating,
    bool? hasExistingRating,
    bool? isRating,
  }) {
    return VoteDialogState(
      movieId: movieId ?? this.movieId,
      userRating: userRating ?? this.userRating,
      initialUserRating: initialUserRating ?? this.initialUserRating,
      hasExistingRating: hasExistingRating ?? this.hasExistingRating,
      isRating: isRating ?? this.isRating,
    );
  }

  @override
  List<Object?> get props => [
    movieId,
    userRating,
    initialUserRating,
    hasExistingRating,
    isRating,
    canBeSaved,
  ];
}
