import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/cart_providers.dart';

class AnimatedCartBadge extends ConsumerStatefulWidget {
  const AnimatedCartBadge({
    super.key,
    this.onPressed,
    this.iconColor,
  });

  final VoidCallback? onPressed;
  final Color? iconColor;

  @override
  ConsumerState<AnimatedCartBadge> createState() => _AnimatedCartBadgeState();
}

class _AnimatedCartBadgeState extends ConsumerState<AnimatedCartBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1, end: 1.28), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.28, end: 1), weight: 60),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = ref.watch(cartItemsCountProvider);

    ref.listen<int>(cartItemsCountProvider, (previous, next) {
      if (next > (previous ?? 0)) {
        _controller.forward(from: 0);
      }
    });

    return ScaleTransition(
      scale: _scale,
      child: IconButton(
        tooltip: 'Panier',
        onPressed: widget.onPressed ?? () => context.go('/cart'),
        icon: Badge(
          isLabelVisible: count > 0,
          label: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              '$count',
              key: ValueKey(count),
            ),
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            color: widget.iconColor,
          ),
        ),
      ),
    );
  }
}
