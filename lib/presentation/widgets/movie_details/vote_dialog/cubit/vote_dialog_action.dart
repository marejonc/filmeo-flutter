sealed class VoteDialogAction {
  const VoteDialogAction();
}

final class VoteDialogActionVoted extends VoteDialogAction {
  const VoteDialogActionVoted(this.rating);

  final double rating;
}
