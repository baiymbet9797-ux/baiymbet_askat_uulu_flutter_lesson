import 'package:flutter/material.dart';

class Shopapp extends StatelessWidget {
  const Shopapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CatalogListPage(),
    );
  }
}
