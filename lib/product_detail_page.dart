import 'package:flutter/material.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentIndex = 0;

  final List<String> sliderImages = [
    "https://picsum.photos/600?random=1",
    "https://picsum.photos/600?random=2",
    "https://picsum.photos/600?random=3",
  ];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------------------------------
            // IMAGE SLIDER
            // ---------------------------------------
            SizedBox(
              height: 280,
              width: double.infinity,
              child: PageView.builder(
                itemCount: sliderImages.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  return Image.network(sliderImages[index], fit: BoxFit.cover);
                },
              ),
            ),

            // DOT INDICATOR
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  sliderImages.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? Colors.grey[800]
                          : Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ---------------------------------------
            // NAME + PRICE
            // ---------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product["name"],
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                "Rp ${product["price"]}",
                style: TextStyle(fontSize: 26, color: Colors.grey[700]),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------------------------------
            // CATEGORY TAGS (Like + Comment Replacement)
            // ---------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: List.generate(product["categories"].length, (index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      product["categories"][index],
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------------------------------
            // DESCRIPTION
            // ---------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product["description"],
                textAlign: TextAlign.left,
                style: TextStyle(
                  height: 1.5,
                  fontSize: 24,
                  color: Colors.grey[800],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
