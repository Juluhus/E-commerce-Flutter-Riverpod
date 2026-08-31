import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_strings.dart';
import '../../domain/entities/product.dart';

void showAddedToCartSnackBar(BuildContext context, Product product) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 2200),
        content: Text('${product.name} ${AppStrings.addedToCartMessage}'),
        action: SnackBarAction(
          label: AppStrings.cart,
          onPressed: () => context.go('/cart'),
        ),
      ),
    );
}
