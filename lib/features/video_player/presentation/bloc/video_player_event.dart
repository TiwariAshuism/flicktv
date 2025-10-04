import 'package:equatable/equatable.dart';

abstract class VideoPlayerEvent extends Equatable {
  const VideoPlayerEvent();

  @override
  List<Object?> get props => [];
}

class ToggleLike extends VideoPlayerEvent {
  final String seriesId;

  const ToggleLike(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}

class ToggleBookmark extends VideoPlayerEvent {
  final String seriesId;

  const ToggleBookmark(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}

class LoadVideoInteractions extends VideoPlayerEvent {
  final String seriesId;

  const LoadVideoInteractions(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}

class ShareVideo extends VideoPlayerEvent {
  final String seriesId;

  const ShareVideo(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}

class ToggleAutoReplay extends VideoPlayerEvent {
  const ToggleAutoReplay();
}

class VideoCompleted extends VideoPlayerEvent {
  final String seriesId;

  const VideoCompleted(this.seriesId);

  @override
  List<Object?> get props => [seriesId];
}
