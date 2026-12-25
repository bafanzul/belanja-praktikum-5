import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/item.dart';
import '../widgets/catalog_banner.dart';
import '../widgets/catalog_frame.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onOpenItem, this.useList = false});

  final ValueChanged<Item> onOpenItem;
  final bool useList;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final items = catalog
        .where(
          (item) =>
              selectedCategory == null || item.category == selectedCategory,
        )
        .toList();

    return CatalogFrame(
      title: const CatalogBrand(),
      body: widget.useList ? _buildList() : _buildCatalog(items),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: catalog.length,
      itemBuilder: (context, index) {
        final item = catalog[index];
        return Card(
          child: ListTile(
            title: Text(item.name),
            subtitle: Text(item.formattedPrice),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => widget.onOpenItem(item),
          ),
        );
      },
    );
  }

  Widget _buildCatalog(List<Item> items) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 5, 20, 22),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: double.infinity, child: CatalogBanner()),
              const SizedBox(height: 21),
              const Text(
                'Katalog produk',
                style: TextStyle(
                  fontFamily: 'Fraunces',
                  color: Palette.ink,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.65,
                ),
              ),
              const SizedBox(height: 4),
              _CategoryPicker(
                selection: selectedCategory,
                onChanged: (category) =>
                    setState(() => selectedCategory = category),
              ),
              const SizedBox(height: 10),
              _ProductGrid(items: items, onTap: widget.onOpenItem),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryPicker extends StatelessWidget {
  const _CategoryPicker({required this.selection, required this.onChanged});
  final Category? selection;
  final ValueChanged<Category?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in [null, ...Category.values])
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ChoiceChip(
                label: Text(category?.label ?? 'Semua'),
                selected: selection == category,
                showCheckmark: false,
                labelPadding: const EdgeInsets.symmetric(horizontal: 5),
                onSelected: (_) => onChanged(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.items, required this.onTap});

  final List<Item> items;
  final ValueChanged<Item> onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final width = constraints.maxWidth;
        final columns = width >= 720
            ? 3
            : width >= 280
            ? 2
            : 1;
        final cardWidth = (width - (columns - 1) * spacing) / columns;
        final photoHeight = (cardWidth * 0.72).clamp(100.0, 184.0);
        final textScale = MediaQuery.textScalerOf(context).scale(15) / 15;

        return GridView.builder(
          primary: false,
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: photoHeight + 26 + 61 * textScale,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return ProductCard(
              item: item,
              photoHeight: photoHeight,
              onTap: () => onTap(item),
            );
          },
        );
      },
    );
  }
}
