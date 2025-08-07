import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/actor_details/cubit/actor_details_cubit.dart';
import 'package:filmeo/presentation/pages/actor_details/cubit/actor_details_state.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/actor_details/actor_details_header.dart';
import 'package:filmeo/presentation/widgets/actor_details/actor_details_info_section.dart';
import 'package:filmeo/presentation/widgets/actor_details/actor_known_movies_section.dart';
import 'package:filmeo/presentation/widgets/actor_details/actor_photos_section.dart';
import 'package:filmeo/presentation/widgets/filmeo_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ActorDetailsPage extends HookWidget {
  const ActorDetailsPage({
    required this.actorId,
    super.key,
  });

  final int actorId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);
    final actorDetailsCubit = useBloc<ActorDetailsCubit>();

    // Load actor details when the widget is first built
    useEffect(() {
      actorDetailsCubit.loadActorDetails(actorId);
      return null;
    }, [actorId]);

    final state = useBlocBuilder(actorDetailsCubit);

    // Listen for side effects
    useBlocListener(actorDetailsCubit, (cubit, value, context) {
      if (value is ActorDetailsErrorState) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value.message),
            backgroundColor: theme.error,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: theme.background,
      body: _buildBody(context, state, theme, l10n),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ActorDetailsState state,
    AppTheme theme,
    AppLocalizations l10n,
  ) {
    return switch (state) {
      ActorDetailsInitialState() || ActorDetailsLoadingState() => const Center(
        child: FilmeoLoader(),
      ),
      ActorDetailsLoadedState() => _buildLoadedContent(
        context,
        state,
        theme,
        l10n,
      ),
      ActorDetailsErrorState() => _buildErrorContent(
        context,
        state,
        theme,
        l10n,
      ),
    };
  }

  Widget _buildLoadedContent(
    BuildContext context,
    ActorDetailsLoadedState state,
    AppTheme theme,
    AppLocalizations l10n,
  ) {
    return CustomScrollView(
      slivers: [
        // Header with actor photo and basic info
        SliverToBoxAdapter(
          child: Stack(
            children: [
              ActorDetailsHeader(actor: state.actor),
              // Back button positioned absolutely
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 24,
                    left: 24,
                  ),
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: SvgPicture.asset(
                      Assets.svgs.back,
                      width: 32,
                      height: 32,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Content with negative margin to overlap header
        SliverToBoxAdapter(
          child: Transform.translate(
            offset: const Offset(0, -16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  // Actor information section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ActorDetailsInfoSection(actor: state.actor),
                  ),
                  const SizedBox(height: 48),

                  // Known movies section
                  ActorKnownMoviesSection(
                    movies: state.knownMovies,
                    actorId: state.actor.id,
                  ),

                  const SizedBox(height: 32),

                  // Photos section
                  ActorPhotosSection(photoUrls: state.photoUrls),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorContent(
    BuildContext context,
    ActorDetailsErrorState state,
    AppTheme theme,
    AppLocalizations l10n,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: theme.secondaryElements,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load actor details',
              style: theme.h4.copyWith(color: theme.typo),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              style: theme.b2.copyWith(color: theme.secondaryElements),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
