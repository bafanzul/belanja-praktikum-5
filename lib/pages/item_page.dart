import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/item.dart';
import '../widgets/catalog_frame.dart';
import '../widgets/product_card.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final itemArgs = ModalRoute.of(context)!.settings.arguments as Item;
    return ProductDetail(item: itemArgs);
  }
}

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    final photo = AspectRatio(
      aspectRatio: 1.2,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ProductPhoto(item: item),
            Positioned(top: 13, right: 13, child: RatingLabel(item: item)),
          ],
        ),
      ),
    );
    final information = _ProductInformation(item: item);

    return CatalogFrame(
      title: const Text(
        'Detail produk',
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
      showBack: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 5, 20, 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 680) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: photo),
                      const SizedBox(width: 30),
                      Expanded(child: information),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [photo, const SizedBox(height: 20), information],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductInformation extends StatelessWidget {
  const _ProductInformation({required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Palette.lime,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              item.category.label,
              style: const TextStyle(
                color: Palette.forest,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item.name,
          style: const TextStyle(
            fontFamily: 'Fraunces',
            color: Palette.ink,
            fontWeight: FontWeight.w700,
            fontSize: 37,
            height: 1.1,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          item.formattedPrice,
          style: const TextStyle(
            color: Palette.forest,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            _ProductFact(icon: Icons.scale_outlined, label: item.unit),
            _ProductFact(
              icon: Icons.inventory_2_outlined,
              label: 'Stok ${item.stock}',
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(color: Palette.line, height: 1),
        const SizedBox(height: 17),
        const Text(
          'Tentang produk',
          style: TextStyle(
            fontSize: 17,
            color: Palette.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          item.description,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Palette.muted,
          ),
        ),
      ],
    );
  }
}

class _ProductFact extends StatelessWidget {
  const _ProductFact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 11),
      decoration: BoxDecoration(
        color: Palette.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Palette.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: Palette.forest),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Palette.ink)),
        ],
      ),
    );
  }
}
