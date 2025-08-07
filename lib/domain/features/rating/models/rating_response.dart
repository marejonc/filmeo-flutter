class RatingResponse {
  const RatingResponse({
    required this.statusCode,
    required this.statusMessage,
    required this.success,
  });

  final int statusCode;
  final String statusMessage;
  final bool success;
}
