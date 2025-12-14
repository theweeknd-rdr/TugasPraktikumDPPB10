import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data disesuaikan dengan nama file di folder assets kamu
  final List<Item> items = const [
    Item(
      name: 'headphone',
      price: 15000000,
      image:
          'assets/no1.jpg', // Pastikan ekstensi .jpg atau .png sesuai file aslinya
      stock: 5,
      rating: 4.8,
    ),
    Item(
      name: 'Monitor LED',
      price: 750000,
      image: 'assets/no2.jpeg',
      stock: 12,
      rating: 4.5,
    ),
    Item(
      name: 'Mouse Gaming',
      price: 6500000,
      image: 'assets/no3.jpeg',
      stock: 8,
      rating: 4.7,
    ),
    Item(
      name: 'Keyboard Mechanical',
      price: 1200000,
      image: 'assets/no4.jpeg',
      stock: 9,
      rating: 4.3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Belanja Elektronik'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/item', arguments: item);
                    },
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Gambar Produk (UBAH KE Image.asset)
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                // <== PENTING: Pakai Image.asset
                                item.image,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                // errorBuilder berguna kalau salah ketik nama file
                                errorBuilder: (ctx, error, stackTrace) =>
                                    const Center(
                                      child: Text('Gagal muat gambar'),
                                    ),
                              ),
                            ),
                          ),
                          // 2. Detail Produk
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Rp ${item.price}',
                                  style: const TextStyle(
                                    color: Colors.teal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text('${item.rating}'),
                                      ],
                                    ),
                                    Text(
                                      'Stok: ${item.stock}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // 3. Footer Identitas
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey[200],
            width: double.infinity,
            child: const Column(
              children: [
                Text(
                  'Ahmad Ammar Salas - 707012400052',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text('D4SIKC-48-01', textAlign: TextAlign.center),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
