import 'package:equatable/equatable.dart';

class Series extends Equatable {
  final String id;
  final String title;
  final String thumbnail;
  final String videoUrl;
  final String description;

  const Series({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.videoUrl,
    required this.description,
  });

  @override
  List<Object?> get props => [id, title, thumbnail, videoUrl, description];
}
