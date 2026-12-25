import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'pages/home_page.dart';
import 'pages/item_page.dart';

void main() => runApp(const NavigatorApp());

class NavigatorApp extends StatelessWidget {
  const NavigatorApp({super.key, this.useList = false});
  final bool useList;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belanja',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          useList: useList,
          onOpenItem: (item) {
            Navigator.pushNamed(context, '/item', arguments: item);
          },
        ),
        '/item': (context) => const ItemPage(),
      },
    );
  }
}
