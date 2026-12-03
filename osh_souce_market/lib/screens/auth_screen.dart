import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/app_data.dart';
import 'client_market_screen.dart';
import 'agent_dashboard_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController loginPhoneCtrl = TextEditingController();
  final TextEditingController loginPassCtrl = TextEditingController();
  final TextEditingController regNameCtrl = TextEditingController();
  final TextEditingController regPhoneCtrl = TextEditingController();
  final TextEditingController regMarketCtrl = TextEditingController();
  final TextEditingController regPointCtrl = TextEditingController();
  final TextEditingController regPassCtrl = TextEditingController();
  void showError(String text) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text(text)));
  }

  void handleLogin() {
    final phone = loginPhoneCtrl.text.trim();
    final pass = loginPassCtrl.text.trim();
    if (AppData.getLast9Digits(phone).length < 9) {
      showError('Введите корректный номер');
      return;
    }
    if (pass.isEmpty) {
      showError('Введите пороль');
      return;
    }
    final user = AppData.findUserByPhone(phone);
    if (user == null) {
      showError('Номер не найден');
      return;
    }
    if (user.password != pass) {
      showError('Неверный пороль');
      return;
    }
    if (user.isAgent) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AgentDashboardPage(agentUser: user)),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ClientMarketPage(currentUser: user)),
      );
    }
  }

  void handleRegister() {
    final name = regNameCtrl.text.trim();
    final phone = regPhoneCtrl.text.trim();
    final market = regMarketCtrl.text.trim();
    final point = regPointCtrl.text.trim();
    final pass = regPassCtrl.text.trim();
    if (name.isEmpty) {
      showError('Введите имя');
      return;
    }
    if (market.isEmpty){
      
    }
  }
}
