import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12/models/product.dart';

void main() {
  group('Product Model Tests', () {
    final product =
        Product(id: '1', name: 'Laptop', price: 1000, discountPercent: 10);

    test('1. Discounted price calculation', () {
      expect(product.discountedPrice, 900.0);
    });

    test('2. fromJson conversion', () {
      final json = {
        'id': '2',
        'name': 'Phone',
        'price': 500.0,
        'discountPercent': 20.0
      };
      final p = Product.fromJson(json);
      expect(p.name, 'Phone');
      expect(p.discountedPrice, 400.0);
    });

    test('3. toJson conversion', () {
      final json = product.toJson();
      expect(json['id'], '1');
    });

    test('4. copyWith name update', () {
      final updated = product.copyWith(name: 'Gaming Laptop');
      expect(updated.name, 'Gaming Laptop');
      expect(updated.price, 1000);
    });

    test('5. Equality check (same ID and Name)', () {
      final sameProduct = Product(id: '1', name: 'Laptop', price: 9999);
      expect(product == sameProduct, isTrue);
    });
  });
}
