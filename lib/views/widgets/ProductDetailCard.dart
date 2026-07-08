import 'package:flutter/material.dart';

class ProductDetailCard extends StatelessWidget {
  final String barcode;
  final VoidCallback onClose;

  const ProductDetailCard({
    super.key,
    required this.barcode,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Row: Title aur Close Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Product Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(),

          // Product Information
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.inventory_2, color: Colors.blue, size: 30),
            ),
            title: const Text("Sample Product Name"),
            subtitle: Text("Barcode: $barcode"),
            trailing: const Text(
              "Rs. 1500",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green
              ),
            ),
          ),
        ],
      ),
    );
  }
}