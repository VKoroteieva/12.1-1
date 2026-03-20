class OrderValidator {
  static bool validateAddress(String street, String city, String zip) {
    return street.isNotEmpty && city.isNotEmpty && zip.length == 5;
  }

  static bool validateCard(String cardNumber) {
    return cardNumber.length == 16 && double.tryParse(cardNumber) != null;
  }

  static bool validateMinAmount(double total) => total >= 50;
}
