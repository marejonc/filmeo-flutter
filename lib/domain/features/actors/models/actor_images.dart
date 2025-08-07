import 'package:filmeo/domain/features/actors/models/actor_image.dart';

class ActorImages {
  const ActorImages({
    required this.id,
    required this.profiles,
  });

  final int id;
  final List<ActorImage> profiles;
}
