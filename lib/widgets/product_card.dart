import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/item.dart';

class ProductPhoto extends StatelessWidget {
  const ProductPhoto({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: item.id,
      child: Image.asset(item.photo, fit: BoxFit.cover, width: double.infinity),
    );
  }
}

class RatingLabel extends StatelessWidget {
  const RatingLabel({super.key, required this.item});
  final Item item;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Rating ${item.formattedRating} dari 5',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Palette.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFF986406),
                size: 15,
              ),
              const SizedBox(width: 3),
              Text(
                item.formattedRating,
                style: const TextStyle(
                  fontSize: 12,
                  color: Palette.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.photoHeight,
  });

  final Item item;
  final VoidCallback onTap;
  final double photoHeight;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Palette.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Palette.line),
        borderRadius: BorderRadius.circular(17),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: photoHeight,
                  child: ProductPhoto(item: item),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(11, 9, 11, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Palette.ink,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${item.unit}  ·  Stok ${item.stock}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Palette.muted,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item.formattedPrice,
                        style: const TextStyle(
                          color: Palette.forest,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(top: 8, right: 8, child: RatingLabel(item: item)),
            const Positioned(
              right: 10,
              bottom: 10,
              child: Icon(Icons.arrow_outward, size: 16, color: Palette.muted),
            ),
          ],
        ),
      ),
    );
  }
}
