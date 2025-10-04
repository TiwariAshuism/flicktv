import 'package:equatable/equatable.dart';
import 'series.dart';

class Category extends Equatable {
  final String id;
  final String title;
  final List<Series> series;

  const Category({
    required this.id,
    required this.title,
    required this.series,
  });

  @override
  List<Object?> get props => [id, title, series];
}
