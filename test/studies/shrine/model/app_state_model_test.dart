// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/studies/shrine/model/app_state_model.dart';
import 'package:gallery/studies/shrine/model/product.dart';
import 'package:gallery/studies/shrine/model/products_repository.dart';

void main() {
  const salesTaxRate = 0.06;
  const shippingCostPerItem = 7.0;

  late AppStateModel model;
  late int notificationCount;

  setUp(() {
    notificationCount = 0;
    model = AppStateModel()..addListener(() => notificationCount++);
  });

  group('ProductsRepository', () {
    test('returns every product for categoryAll', () {
      final products = ProductsRepository.loadProducts(categoryAll);

      expect(products, isNotEmpty);
      expect(
        products.map((product) => product.id).toSet(),
        hasLength(products.length),
      );
    });

    test('filters products by category', () {
      for (final category in categories.where((c) => c != categoryAll)) {
        final products = ProductsRepository.loadProducts(category);

        expect(products, isNotEmpty);
        expect(products.every((product) => product.category == category), true);
      }
    });

    test('categories partition the full catalog', () {
      final all = ProductsRepository.loadProducts(categoryAll);
      final byCategory = categories
          .where((category) => category != categoryAll)
          .expand(ProductsRepository.loadProducts)
          .toList();

      expect(byCategory, hasLength(all.length));
    });
  });

  group('Product', () {
    test('derives its asset name from its id', () {
      final product = Product(
        category: categoryHome,
        id: 12,
        isFeatured: false,
        name: _productName,
        price: 42,
      );

      expect(product.assetName, '12-0.jpg');
      expect(product.assetPackage, 'shrine_images');
      expect(product.assetAspectRatio, 1);
    });
  });

  group('AppStateModel', () {
    test('notifies its listeners when the cart changes', () async {
      expect(notificationCount, 0);

      model.addProductToCart(1);
      // Notifications are batched in a microtask by [Model].
      await Future<void>.delayed(Duration.zero);

      expect(notificationCount, 1);
    });

    test('starts empty with all products selected', () {
      expect(model.productsInCart, isEmpty);
      expect(model.totalCartQuantity, 0);
      expect(model.selectedCategory, categoryAll);
      expect(model.getProducts(), isEmpty);
      expect(model.subtotalCost, 0);
      expect(model.shippingCost, 0);
      expect(model.tax, 0);
      expect(model.totalCost, 0);
    });

    test('loadProducts exposes the repository products', () {
      model.loadProducts();

      expect(
        model.getProducts(),
        hasLength(ProductsRepository.loadProducts(categoryAll).length),
      );
    });

    test('getProducts is filtered by the selected category', () {
      model.loadProducts();
      model.setCategory(categoryClothing);

      expect(model.selectedCategory, categoryClothing);
      expect(
        model.getProducts().every((p) => p.category == categoryClothing),
        true,
      );
    });

    test('getProducts returns a copy that callers cannot mutate', () {
      model.loadProducts();
      final products = model.getProducts()..clear();

      expect(products, isEmpty);
      expect(model.getProducts(), isNotEmpty);
    });

    test('addProductToCart increments the quantity of an existing item', () {
      model
        ..addProductToCart(1)
        ..addProductToCart(1)
        ..addProductToCart(2);

      expect(model.productsInCart, {1: 2, 2: 1});
      expect(model.totalCartQuantity, 3);
    });

    test('addMultipleProductsToCart accumulates quantities', () {
      model
        ..addMultipleProductsToCart(1, 3)
        ..addMultipleProductsToCart(1, 2);

      expect(model.productsInCart, {1: 5});
      expect(model.totalCartQuantity, 5);
    });

    test('addMultipleProductsToCart rejects non-positive quantities', () {
      expect(() => model.addMultipleProductsToCart(1, 0), throwsAssertionError);
    });

    test('productsInCart is a copy that callers cannot mutate', () {
      model.addProductToCart(1);
      model.productsInCart.clear();

      expect(model.productsInCart, {1: 1});
    });

    test('removeItemFromCart decrements and then drops the entry', () {
      model.addMultipleProductsToCart(1, 2);

      model.removeItemFromCart(1);
      expect(model.productsInCart, {1: 1});

      model.removeItemFromCart(1);
      expect(model.productsInCart, isEmpty);
    });

    test('removeItemFromCart ignores products that are not in the cart', () {
      model.removeItemFromCart(1);

      expect(model.productsInCart, isEmpty);
    });

    test('clearCart empties the cart', () {
      model
        ..addProductToCart(1)
        ..addProductToCart(2)
        ..clearCart();

      expect(model.productsInCart, isEmpty);
      expect(model.totalCartQuantity, 0);
    });

    test('getProductById finds the matching product', () {
      model.loadProducts();
      final product = ProductsRepository.loadProducts(categoryAll).last;

      expect(model.getProductById(product.id).id, product.id);
      expect(() => model.getProductById(-1), throwsStateError);
    });

    test('costs are derived from the products in the cart', () {
      model.loadProducts();
      final products = ProductsRepository.loadProducts(categoryAll);
      model
        ..addMultipleProductsToCart(products[0].id, 2)
        ..addProductToCart(products[1].id);

      final expectedSubtotal = products[0].price * 2 + products[1].price;

      expect(model.subtotalCost, expectedSubtotal);
      expect(model.shippingCost, 3 * shippingCostPerItem);
      expect(model.tax, expectedSubtotal * salesTaxRate);
      expect(
        model.totalCost,
        expectedSubtotal +
            3 * shippingCostPerItem +
            expectedSubtotal * salesTaxRate,
      );
      expect(model.toString(), 'AppStateModel(totalCost: ${model.totalCost})');
    });
  });
}

String _productName(BuildContext context) => 'name';
