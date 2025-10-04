import 'package:equatable/equatable.dart';

abstract class VideoPlayerState extends Equatable {
  const VideoPlayerState();

  @override
  List<Object?> get props => [];
}

class VideoPlayerInitial extends VideoPlayerState {}

class VideoPlayerLoaded extends VideoPlayerState {
  final Map<String, bool> likedVideos;
  final Map<String, bool> bookmarkedVideos;
  final Map<String, int> likeCounts;
  final Map<String, int> commentCounts;
  final bool autoReplayEnabled;

  const VideoPlayerLoaded({
    required this.likedVideos,
    required this.bookmarkedVideos,
    required this.likeCounts,
    required this.commentCounts,
    this.autoReplayEnabled = true,
  });

  @override
  List<Object?> get props => [
        likedVideos,
        bookmarkedVideos,
        likeCounts,
        commentCounts,
        autoReplayEnabled,
      ];

  VideoPlayerLoaded copyWith({
    Map<String, bool>? likedVideos,
    Map<String, bool>? bookmarkedVideos,
    Map<String, int>? likeCounts,
    Map<String, int>? commentCounts,
    bool? autoReplayEnabled,
  }) {
    return VideoPlayerLoaded(
      likedVideos: likedVideos ?? this.likedVideos,
      bookmarkedVideos: bookmarkedVideos ?? this.bookmarkedVideos,
      likeCounts: likeCounts ?? this.likeCounts,
      commentCounts: commentCounts ?? this.commentCounts,
      autoReplayEnabled: autoReplayEnabled ?? this.autoReplayEnabled,
    );
  }

  bool isLiked(String seriesId) => likedVideos[seriesId] ?? false;
  bool isBookmarked(String seriesId) => bookmarkedVideos[seriesId] ?? false;
  int getLikeCount(String seriesId) => likeCounts[seriesId] ?? 0;
  int getCommentCount(String seriesId) => commentCounts[seriesId] ?? 0;
}

class VideoPlayerError extends VideoPlayerState {
  final String message;

  const VideoPlayerError(this.message);

  @override
  List<Object?> get props => [message];
}

class VideoShouldReplay extends VideoPlayerState {
  final String seriesId;

  const VideoShouldReplay(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}
