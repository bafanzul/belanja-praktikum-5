import 'package:flutter/material.dart';

import '../app_theme.dart';

class CatalogFrame extends StatelessWidget {
  const CatalogFrame({
    super.key,
    required this.title,
    required this.body,
    this.showBack = false,
  });

  final Widget title;
  final Widget body;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: showBack,
        title: title,
        titleSpacing: showBack ? 4 : 20,
        toolbarHeight: 66,
      ),
      body: body,
      bottomNavigationBar: const _StudentFooter(),
    );
  }
}

class _StudentFooter extends StatelessWidget {
  const _StudentFooter();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Palette.paper,
        border: Border(top: BorderSide(color: Palette.line)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: const [
            Icon(Icons.school_outlined, size: 17, color: Palette.muted),
            Text(
              'bayu Fangki zulkarnaen',
              style: TextStyle(color: Palette.ink, fontWeight: FontWeight.w700),
            ),
            Text('·', style: TextStyle(color: Palette.muted)),
            Text('NIM 23520004', style: TextStyle(color: Palette.muted)),
          ],
        ),
      ),
    );
  }
}

class CatalogBrand extends StatelessWidget {
  const CatalogBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Palette.lime,
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(Icons.shopping_basket_outlined, size: 20),
        ),
        const SizedBox(width: 10),
        const Text(
          'Belanja.',
          style: TextStyle(
            fontFamily: 'Fraunces',
            fontWeight: FontWeight.w700,
            fontSize: 27,
            letterSpacing: -1,
          ),
        ),
      ],
    );
  }
}
