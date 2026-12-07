import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'theme.dart';

void main() => runApp(const NovaStoreApp());

class NovaStoreApp extends StatelessWidget {
  const NovaStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NOVA Store',
      debugShowCheckedModeBanner: false,
      theme: buildNovaTheme(),
      home: const HomePage(),
    );
  }
}
