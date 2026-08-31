import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/catalog_filters.dart';
import '../../providers/catalog_filter_providers.dart';
import '../../providers/product_providers.dart';
import '../../widgets/async_value_widget.dart';
import '../../widgets/cart_badge.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_skeleton.dart';
import '../../widgets/product_grid.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filtered = ref.watch(filteredProductsProvider);
    final query = ref.watch(catalogQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shoply'),
        actions: const [
          AnimatedCartBadge(),
          SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: _SearchField(),
          ),
          const SizedBox(height: 12),
          const _CategoryChips(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    filtered.maybeWhen(
                      data: (products) => Formatters.productCount(products.length),
                      orElse: () => AppStrings.catalog,
                    ),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
                const _SortButton(),
              ],
            ),
          ),
          Expanded(
            child: AsyncValueWidget(
              value: filtered,
              loading: const LoadingSkeleton(),
              onRetry: () => ref.read(productsProvider.notifier).retry(),
              data: (products) {
                if (products.isEmpty) {
                  return EmptyState(
                    icon: Icons.search_off,
                    title: AppStrings.noProductsFound,
                    subtitle: query.search.isEmpty
                        ? 'Essayez une autre catégorie ou un autre tri.'
                        : 'Aucun résultat pour « ${query.search} ».',
                    action: TextButton(
                      onPressed: () =>
                          ref.read(catalogQueryProvider.notifier).reset(),
                      child: const Text('Réinitialiser les filtres'),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(productsProvider);
                    await ref.read(productsProvider.future);
                  },
                  child: ProductGrid(products: products),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends ConsumerStatefulWidget {
  const _SearchField();

  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(catalogQueryProvider).search,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onChanged: (value) {
        ref.read(catalogQueryProvider.notifier).setSearch(value);
        setState(() {});
      },
      decoration: InputDecoration(
        hintText: AppStrings.searchHint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Effacer',
                onPressed: () {
                  _controller.clear();
                  ref.read(catalogQueryProvider.notifier).setSearch('');
                  setState(() {});
                },
                icon: const Icon(Icons.close),
              ),
      ),
    );
  }
}

class _CategoryChips extends ConsumerWidget {
  const _CategoryChips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(catalogQueryProvider).category;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: ProductCategory.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = ProductCategory.values[index];
          return FilterChip(
            label: Text(category.label),
            selected: selected == category,
            onSelected: (_) =>
                ref.read(catalogQueryProvider.notifier).setCategory(category),
          );
        },
      ),
    );
  }
}

class _SortButton extends ConsumerWidget {
  const _SortButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(catalogQueryProvider).sort;

    return PopupMenuButton<ProductSort>(
      tooltip: AppStrings.sort,
      initialValue: current,
      onSelected: (sort) =>
          ref.read(catalogQueryProvider.notifier).setSort(sort),
      itemBuilder: (context) {
        return ProductSort.values
            .map(
              (sort) => PopupMenuItem(
                value: sort,
                child: Text(sort.label),
              ),
            )
            .toList();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.sort, size: 20),
            const SizedBox(width: 6),
            Text(current.label),
          ],
        ),
      ),
    );
  }
}
