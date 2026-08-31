import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/favorites_providers.dart';

class FavoriteIconButton extends ConsumerWidget {
  const FavoriteIconButton({
    super.key,
    required this.productId,
    this.color,
  });

  final String productId;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(productId));
    final scheme = Theme.of(context).colorScheme;

    return IconButton(
      tooltip: isFavorite ? 'Retirer des favoris' : 'Ajouter aux favoris',
      onPressed: () => ref.read(favoritesProvider.notifier).toggle(productId),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        transitionBuilder: (child, animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color: color ?? (isFavorite ? scheme.error : scheme.onSurface),
        ),
      ),
    );
  }
}
