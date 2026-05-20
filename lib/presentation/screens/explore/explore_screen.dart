import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';
import '../../widgets/meal_card.dart';
import '../../../domain/models/category.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final filteredMealsAsync = ref.watch(filteredMealsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          categoriesAsync.when(
            data: (categories) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: categories.map<Widget>((MealCategory cat) {
                  final isSelected = selectedCategory == cat.name;
                  return FilterChip(
                    label: Text(cat.name),
                    selected: isSelected,
                    onSelected: (_) {
                      ref.read(selectedCategoryProvider.notifier).state =
                          isSelected ? null : cat.name;
                    },
                    selectedColor: Theme.of(context).colorScheme.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  );
                }).toList(),
              ),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
          ),
          const Divider(),
          Expanded(
            child: selectedCategory == null
                ? const Center(
                    child: Text(
                      'Select a category to explore meals',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : filteredMealsAsync.when(
                    data: (meals) => meals.isEmpty
                        ? const Center(child: Text('No meals found'))
                        : ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: meals.length,
                            itemBuilder: (_, i) => MealCard(
                              meal: meals[i],
                              onTap: () =>
                                  context.push('/detail/${meals[i].id}'),
                            ),
                          ),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text('Error: $e')),
                  ),
          ),
        ],
      ),
    );
  }
}