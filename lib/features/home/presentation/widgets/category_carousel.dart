import 'package:flutter/material.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/series.dart';
import 'series_thumbnail.dart';

class CategoryCarousel extends StatelessWidget {
  final Category category;
  final Function(Series) onSeriesTap;

  const CategoryCarousel({
    super.key,
    required this.category,
    required this.onSeriesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            category.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: category.series.length,
            itemBuilder: (context, index) {
              final series = category.series[index];
              return SeriesThumbnail(
                series: series,
                onTap: () => onSeriesTap(series),
              );
            },
          ),
        ),
      ],
    );
  }
}
