import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/providers.dart';
import '../../../domain/models/meal.dart';
import '../../../core/theme/app_theme.dart';

class DetailScreen extends ConsumerStatefulWidget {
  final String mealId;
  const DetailScreen({super.key, required this.mealId});

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {

  void _toggleFavourite(Meal meal, bool isFav) async {
    final repo = ref.read(mealRepositoryProvider);
    if (isFav) {
      await repo.removeFavourite(meal.id);
    } else {
      await repo.addFavourite(meal);
    }
    ref.refresh(isFavouriteProvider(meal.id));
    ref.refresh(favouritesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final mealAsync = ref.watch(mealDetailProvider(widget.mealId));
    final isFavAsync = ref.watch(isFavouriteProvider(widget.mealId));

    return Scaffold(
      body: mealAsync.when(
        data: (meal) {
          if (meal == null) {
            return const Center(child: Text('Meal not found'));
          }
          final isFav = isFavAsync.asData?.value ?? false;

          return CustomScrollView(
            slivers: [
              // App Bar with Image
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: CachedNetworkImage(
                    imageUrl: meal.thumbnail,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: Colors.grey[200]),
                    errorWidget: (_, __, ___) => const Icon(Icons.error),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                    onPressed: () => _toggleFavourite(meal, isFav),
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        meal.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Tags Row
                      Row(
                        children: [
                          _Tag(meal.category, color: AppTheme.primary),
                          const SizedBox(width: 8),
                          _Tag(meal.area, color: AppTheme.secondary),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Ingredients
                      const Text(
                        'Ingredients',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(meal.ingredients.length, (i) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            children: [
                              const Icon(Icons.circle,
                                  size: 6, color: AppTheme.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${meal.ingredients[i]}'
                                  '${i < meal.measures.length ? ' — ${meal.measures[i]}' : ''}',
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 20),

                      // Instructions
                      const Text(
                        'Instructions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        meal.instructions,
                        style: const TextStyle(height: 1.6),
                      ),
                      const SizedBox(height: 20),

                      // YouTube button
                      if (meal.youtube != null && meal.youtube!.isNotEmpty)
                        ElevatedButton.icon(
                          onPressed: () async {
                            final uri = Uri.parse(meal.youtube!);
                            if (await canLaunchUrl(uri)) launchUrl(uri);
                          },
                          icon: const Icon(Icons.play_circle_outline),
                          label: const Text('Watch on YouTube'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color;
  const _Tag(this.text, {required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }
}