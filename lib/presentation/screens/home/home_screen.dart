import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';
import '../../widgets/meal_card.dart';
import '../../widgets/category_card.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealsAsync = ref.watch(mealsProvider);
    final categoriesAsync = ref.watch(categoriesProvider);
    final randomMealAsync = ref.watch(randomMealProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍴 Recipe Finder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.refresh(randomMealProvider),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.refresh(mealsProvider);
          ref.refresh(categoriesProvider);
          ref.refresh(randomMealProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Random Meal
              const SectionHeader(title: '✨ Random Suggestion'),
              const SizedBox(height: 8),
              randomMealAsync.when(
                data: (meal) => meal != null
                    ? MealCard(
                        meal: meal,
                        onTap: () => context.push('/detail/${meal.id}'),
                      )
                    : const SizedBox(),
                loading: () => const _ShimmerCard(),
                error: (e, _) => Text('Error: $e'),
              ),
              const SizedBox(height: 20),

              // Categories
              const SectionHeader(title: '📂 Categories'),
              const SizedBox(height: 8),
              categoriesAsync.when(
                data: (cats) => SizedBox(
                  height: 110,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cats.length,
                    itemBuilder: (_, i) => CategoryCard(
                      category: cats[i],
                      onTap: () => context.go('/explore'),
                    ),
                  ),
                ),
                loading: () => const CircularProgressIndicator(),
                error: (e, _) => Text('Error: $e'),
              ),
              const SizedBox(height: 20),

              // Popular Meals
              const SectionHeader(title: '🔥 Popular Meals'),
              const SizedBox(height: 8),
              mealsAsync.when(
                data: (meals) => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: meals.take(10).length,
                  itemBuilder: (_, i) => MealCard(
                    meal: meals[i],
                    onTap: () => context.push('/detail/${meals[i].id}'),
                  ),
                ),
                loading: () => const CircularProgressIndicator(),
                error: (e, _) => Text('Error: $e'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}