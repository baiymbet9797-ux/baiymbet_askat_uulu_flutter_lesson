import '../models/user.dart';
import '../models/product.dart';
import '../models/order.dart';

class AppData {
  static String getLast9Digits(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length >= 9) {
      return digits.substring(digits.length - 9);
    }
    return digits;
  }

  static List<AppUser> users = [
    AppUser(
      name: 'Ваше имя',
      phone: 'Ваш номер телефона',
      marketName: 'Название рынка',
      pointName: 'Номер контейнера',
      password: 'Ваш пороль для входа',
      isAgent: true,
    ),
  ];

  static AppUser? findUserByPhone(String phone) {}
  static List<SauceProduct> products = [
    SauceProduct(
      id: '1',
      name: 'Устричный соус',
      category: 'Устричный соус',
      price: 'Цена',
      volume: 'Объем товара',
      perBox: 'Количество шт в коробке',
    ),
  ];
}
