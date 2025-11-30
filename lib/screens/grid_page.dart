import 'package:flutter/material.dart';
import 'package:ppbuts_faizazzikri_2030102044/data/products_data.dart';
import 'package:ppbuts_faizazzikri_2030102044/widgets/product_card.dart';
import 'detail_page.dart';

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount;
    if (width >= 1000) {
      crossAxisCount = 4;
    } else if (width >= 700) {
      crossAxisCount = 3;
    } else if (width >= 480) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 1;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Grid Produk')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final p = products[index];
            return ProductCard(product: p, onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(product: p)));
            });
          },
        ),
      ),
    );
  }
}
