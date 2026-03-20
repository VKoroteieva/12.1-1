import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:practice_12/models/product.dart';
import 'package:practice_12/services/shopping_cart.dart';

class MockPromoRepo extends Mock implements PromoCodeRepository {}

void main() {
  late ShoppingCart cart;
  late MockPromoRepo mockRepo;
  final p1 = Product(id: '1', name: 'A', price: 100);

  setUp(() {
    mockRepo = MockPromoRepo();
    cart = ShoppingCart(mockRepo);
  });

  group('ShoppingCart Tests', () {
    test('6. addItem adds product to cart', () {
      cart.addItem(p1, 2);
      expect(cart.items.length, 1);
      expect(cart.total, 200.0);
    });

    test('7. removeItem removes product by ID', () {
      cart.addItem(p1, 1);
      cart.removeItem('1');
      expect(cart.items.isEmpty, isTrue);
    });

    test('8. Apply promo code 20%', () {
      when(() => mockRepo.getDiscount('SAVE20')).thenReturn(0.2);
      cart.addItem(p1, 1);
      cart.applyPromoCode('SAVE20');
      expect(cart.total, 80.0);
      verify(() => mockRepo.getDiscount('SAVE20')).called(1);
    });

    test('9. Adding quantity 0 should not change cart', () {
      cart.addItem(p1, 0);
      expect(cart.items.isEmpty, isTrue);
    });

    test('10. Total with multiple different products', () {
      final p2 = Product(id: '2', name: 'B', price: 50);
      cart.addItem(p1, 1); // 100
      cart.addItem(p2, 2); // 100
      expect(cart.total, 200.0);
    });
  });
}
