import 'package:flutter/material.dart';
import 'package:ppbuts_faizazzikri_2030102044/widgets/app_header.dart';
import 'package:ppbuts_faizazzikri_2030102044/widgets/nav_button.dart';
import 'package:ppbuts_faizazzikri_2030102044/screens/grid_page.dart';
import 'package:ppbuts_faizazzikri_2030102044/data/products_data.dart';
import 'package:ppbuts_faizazzikri_2030102044/widgets/product_card.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Responsive: hitung crossAxisCount untuk grid kecil di home
    final width = MediaQuery.of(context).size.width;
    final isLarge = width > 600;

    return Scaffold(
      appBar: const AppHeader(title: 'Katalog Produk'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row + Column usage: header + description
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(radius: 28, child: Icon(Icons.shopping_bag)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Selamat datang!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Temukan produk terbaik kami.'),
                      ],
                    ),
                  ),
                  // spacer (Row/Expanded/Spacer example)
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search),
                  )
                ],
              ),

              const SizedBox(height: 16),

              // Navigation buttons (Row)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    NavButton(label: 'Lihat Grid', icon: Icons.grid_on, onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const GridPage()));
                    }),
                    const SizedBox(width: 8),
                    NavButton(label: 'Semua Produk', icon: Icons.list, onPressed: () {
                      // scroll to list or navigate to same page; for demo we show detail of first product
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(product: products.first)));
                    }),
                    const SizedBox(width: 8),
                    NavButton(label: 'Favorit', icon: Icons.favorite, onPressed: () {}),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Scrollable area containing a small grid/list of products (scrollable layout)
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // adaptive: show more columns on wide screens
                    final crossAxisCount = isLarge ? 3 : (constraints.maxWidth > 400 ? 2 : 1);
                    return GridView.builder(
                      itemCount: products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index) {
                        final p = products[index];
                        return ProductCard(
                          product: p,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(product: p)));
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
