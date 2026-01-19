import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/provider/filter_procvider.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(filterProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: PopScope(
        canPop: true,
        child: Column(
          children: [
            SwitchListTile(
              value: filters[Filters.glutenFree]!,
              onChanged: (value) {
                ref
                    .read(filterProvider.notifier)
                    .setfilter(Filters.glutenFree, value);
              },
              title: const Text('Gluten Free'),
              subtitle: const Text('Only include gluten free meals'),
            ),

            SwitchListTile(
              value: filters[Filters.vegan]!,
              onChanged: (value) {
                ref
                    .read(filterProvider.notifier)
                    .setfilter(Filters.vegan, value);
              },
              title: const Text('Vegan'),
              subtitle: const Text('Only include vegan meals'),
            ),

            SwitchListTile(
              value: filters[Filters.vegetarian]!,
              onChanged: (value) {
                ref
                    .read(filterProvider.notifier)
                    .setfilter(Filters.vegetarian, value);
              },
              title: const Text('Vegetarian'),
              subtitle: const Text('Only include vegetarian meals'),
            ),

            SwitchListTile(
              value: filters[Filters.lactose]!,
              onChanged: (value) {
                ref
                    .read(filterProvider.notifier)
                    .setfilter(Filters.lactose, value);
              },
              title: const Text('Lactose Free'),
              subtitle: const Text('Only include lactose free meals'),
            ),
          ],
        ),
      ),
    );
  }
}
