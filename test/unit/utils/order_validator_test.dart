import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12/utils/order_validator.dart';

void main() {
  group('OrderValidator Tests', () {
    test('11. Valid address returns true', () {
      expect(OrderValidator.validateAddress('Shevchenka', 'Kyiv', '01001'),
          isTrue);
    });

    test('12. Invalid address (empty street) returns false', () {
      expect(OrderValidator.validateAddress('', 'Kyiv', '01001'), isFalse);
    });

    test('13. Card validation (16 digits)', () {
      expect(OrderValidator.validateCard('1234567812345678'), isTrue);
      expect(OrderValidator.validateCard('1234'), isFalse);
    });

    test('14. Minimum amount validation (>= 50)', () {
      expect(OrderValidator.validateMinAmount(50.0), isTrue);
      expect(OrderValidator.validateMinAmount(49.9), isFalse);
    });

    test('15. Zip code validation (must be 5 chars)', () {
      expect(OrderValidator.validateAddress('Street', 'City', '123'), isFalse);
    });
  });
}
