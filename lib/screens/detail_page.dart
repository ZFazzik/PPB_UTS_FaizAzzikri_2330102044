import 'package:flutter/material.dart';
import 'package:ppbuts_faizazzikri_2030102044/models/product.dart';

class DetailPage extends StatelessWidget {
  final Product product;
  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Stack example: gambar + overlay text + positioned back button
            SizedBox(
              height: screenHeight * 0.36,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // background image
                  product.image.startsWith('http')
                      ? Image.network(product.image, fit: BoxFit.cover)
                      : Image.asset(product.image, fit: BoxFit.cover),
                  // dark gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // Positioned text at bottom
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Rp ${product.price.toInt()}', style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                  // Positioned top-left floating action (example)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.black45,
                      child: IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable content below (ListView-like content with padding)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Deskripsi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(product.description),
                  const SizedBox(height: 16),
                  const Text('Spesifikasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  // Use Column with Rows (multi-child layout)
                  Row(
                    children: const [
                      Icon(Icons.check_circle, size: 18),
                      SizedBox(width: 8),
                      Expanded(child: Text('Kondisi: Baru')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(Icons.local_shipping, size: 18),
                      SizedBox(width: 8),
                      Expanded(child: Text('Pengiriman: 2-4 hari kerja')),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: const Text('Tambah ke Keranjang'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
