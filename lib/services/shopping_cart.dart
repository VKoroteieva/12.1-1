import '../models/product.dart';

abstract class PromoCodeRepository {
  double getDiscount(String code);
}

class ShoppingCart {
  final PromoCodeRepository promoRepo;
  final Map<Product, int> items = {};
  double _promoDiscount = 0;

  ShoppingCart(this.promoRepo);

  void addItem(Product product, int quantity) {
    if (quantity <= 0) return;
    items[product] = (items[product] ?? 0) + quantity;
  }

  void removeItem(String productId) {
    items.removeWhere((product, qty) => product.id == productId);
  }

  void applyPromoCode(String code) {
    _promoDiscount = promoRepo.getDiscount(code);
  }

  double get total {
    double sum = 0;
    items.forEach((product, qty) => sum += product.discountedPrice * qty);
    return sum * (1 - _promoDiscount);
  }
}
