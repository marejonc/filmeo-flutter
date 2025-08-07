class RequestToken {
  const RequestToken({
    required this.token,
    required this.expiresAt,
    required this.success,
  });

  final String token;
  final String expiresAt;
  final bool success;
}
