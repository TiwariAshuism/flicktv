import 'package:flutter_bloc/flutter_bloc.dart';
import 'video_player_event.dart';
import 'video_player_state.dart';

class VideoPlayerBloc extends Bloc<VideoPlayerEvent, VideoPlayerState> {
  VideoPlayerBloc() : super(VideoPlayerInitial()) {
    on<LoadVideoInteractions>(_onLoadVideoInteractions);
    on<ToggleLike>(_onToggleLike);
    on<ToggleBookmark>(_onToggleBookmark);
    on<ShareVideo>(_onShareVideo);
    on<ToggleAutoReplay>(_onToggleAutoReplay);
    on<VideoCompleted>(_onVideoCompleted);
  }

  void _onLoadVideoInteractions(
    LoadVideoInteractions event,
    Emitter<VideoPlayerState> emit,
  ) {
    final likedVideos = <String, bool>{};
    final bookmarkedVideos = <String, bool>{};
    final likeCounts = <String, int>{};
    final commentCounts = <String, int>{};

    likeCounts[event.seriesId] = (event.seriesId.hashCode % 1000).abs() + 100;
    commentCounts[event.seriesId] = (event.seriesId.hashCode % 50).abs() + 10;

    emit(VideoPlayerLoaded(
      likedVideos: likedVideos,
      bookmarkedVideos: bookmarkedVideos,
      likeCounts: likeCounts,
      commentCounts: commentCounts,
    ));
  }

  void _onToggleLike(
    ToggleLike event,
    Emitter<VideoPlayerState> emit,
  ) {
    if (state is VideoPlayerLoaded) {
      final currentState = state as VideoPlayerLoaded;
      final newLikedVideos = Map<String, bool>.from(currentState.likedVideos);
      final newLikeCounts = Map<String, int>.from(currentState.likeCounts);

      final isCurrentlyLiked = newLikedVideos[event.seriesId] ?? false;
      newLikedVideos[event.seriesId] = !isCurrentlyLiked;

      final currentCount = newLikeCounts[event.seriesId] ?? 0;
      if (isCurrentlyLiked) {
        newLikeCounts[event.seriesId] = currentCount - 1;
      } else {
        newLikeCounts[event.seriesId] = currentCount + 1;
      }

      emit(currentState.copyWith(
        likedVideos: newLikedVideos,
        likeCounts: newLikeCounts,
      ));
    }
  }

  void _onToggleBookmark(
    ToggleBookmark event,
    Emitter<VideoPlayerState> emit,
  ) {
    if (state is VideoPlayerLoaded) {
      final currentState = state as VideoPlayerLoaded;
      final newBookmarkedVideos = Map<String, bool>.from(currentState.bookmarkedVideos);

      final isCurrentlyBookmarked = newBookmarkedVideos[event.seriesId] ?? false;
      newBookmarkedVideos[event.seriesId] = !isCurrentlyBookmarked;

      emit(currentState.copyWith(
        bookmarkedVideos: newBookmarkedVideos,
      ));
    }
  }

  void _onShareVideo(
    ShareVideo event,
    Emitter<VideoPlayerState> emit,
  ) {
    // Handle sharing logic here
  }

  void _onToggleAutoReplay(
    ToggleAutoReplay event,
    Emitter<VideoPlayerState> emit,
  ) {
    if (state is VideoPlayerLoaded) {
      final currentState = state as VideoPlayerLoaded;
      emit(currentState.copyWith(
        autoReplayEnabled: !currentState.autoReplayEnabled,
      ));
    }
  }

  void _onVideoCompleted(
    VideoCompleted event,
    Emitter<VideoPlayerState> emit,
  ) {
    if (state is VideoPlayerLoaded) {
      final currentState = state as VideoPlayerLoaded;
      if (currentState.autoReplayEnabled) {
        // Emit a state that indicates the video should replay
        emit(VideoShouldReplay(event.seriesId));
        // Then emit back to loaded state to continue normal operations
        emit(currentState);
      }
    }
  }
}
