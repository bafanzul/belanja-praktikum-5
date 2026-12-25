enum Category {
  pantry('Sembako'),
  produce('Buah'),
  dairy('Susu'),
  bakery('Roti');

  const Category(this.label);
  final String label;
}

class Item {
  const Item({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.category,
    required this.stock,
    required this.rating,
    required this.description,
  });

  final String id;
  final String name;
  final int price;
  final String unit;
  final Category category;
  final int stock;
  final double rating;
  final String description;

  String get photo => 'assets/products/$id.webp';
  String get formattedPrice =>
      'Rp${price.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';
  String get formattedRating => rating.toStringAsFixed(1).replaceAll('.', ',');
}

const catalog = [
  Item(
    id: 'gula-pasir',
    name: 'Gula Pasir',
    price: 17500,
    unit: '1 kg',
    category: Category.pantry,
    stock: 24,
    rating: 4.8,
    description:
        'Gula pasir berbutir halus yang mudah larut. Cocok untuk teh, kopi, dan adonan kue rumahan.',
  ),
  Item(
    id: 'garam-laut',
    name: 'Garam Laut',
    price: 12000,
    unit: '250 g',
    category: Category.pantry,
    stock: 18,
    rating: 4.7,
    description:
        'Kristal garam laut bertekstur kasar untuk bumbu masak atau taburan akhir pada hidangan.',
  ),
  Item(
    id: 'alpukat-hass',
    name: 'Alpukat Hass',
    price: 28500,
    unit: '500 g',
    category: Category.produce,
    stock: 12,
    rating: 4.9,
    description:
        'Alpukat berdaging lembut dengan rasa gurih. Nikmati langsung, lumatkan untuk roti panggang, atau campurkan ke salad.',
  ),
  Item(
    id: 'stroberi-segar',
    name: 'Stroberi Segar',
    price: 32000,
    unit: '250 g',
    category: Category.produce,
    stock: 9,
    rating: 4.8,
    description:
        'Stroberi dengan rasa manis sedikit asam. Sajikan dingin atau tambahkan ke yoghurt, oatmeal, dan pencuci mulut.',
  ),
  Item(
    id: 'susu-segar',
    name: 'Susu Segar',
    price: 24000,
    unit: '1 liter',
    category: Category.dairy,
    stock: 16,
    rating: 4.6,
    description:
        'Susu sapi pasteurisasi dengan rasa lembut. Simpan di lemari es dan sajikan dingin.',
  ),
  Item(
    id: 'roti-sourdough',
    name: 'Roti Sourdough',
    price: 38000,
    unit: '450 g',
    category: Category.bakery,
    stock: 7,
    rating: 4.9,
    description:
        'Roti fermentasi alami dengan kulit renyah dan bagian dalam yang kenyal. Iris dan panggang sebentar sebelum disajikan.',
  ),
];
