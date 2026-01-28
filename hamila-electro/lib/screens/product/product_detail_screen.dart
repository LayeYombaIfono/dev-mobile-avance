import 'package:flutter/material.dart';
import 'package:hamila_electro/core/utils/helpers.dart';
import 'package:hamila_electro/models/product.dart';
import 'package:hamila_electro/widgets/custom_button.dart';

import '../../core/constants/text_styles.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: Text(product.name, style: AppTextStyles.h2),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 420),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x14000000), // Black with 8% opacity
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // IMAGE
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: product.imageUrl.isNotEmpty
                      ? Image.network(
                          product.imageUrl,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          height: 200,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 60,
                            color: Colors.grey,
                          ),
                        ),
                ),

                // CONTENU
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nom
                      Text(product.name, style: AppTextStyles.h2),

                      const SizedBox(height: 8),

                      // Prix
                      Text(
                        "Prix : ${product.price.toStringAsFixed(0)} GNF",
                        style: AppTextStyles.body,
                      ),

                      const SizedBox(height: 12),

                      // Description
                      Text(
                        product.description.isNotEmpty
                            ? product.description
                            : "Aucune description disponible pour ce produit.",
                        style: AppTextStyles.caption,
                      ),

                      const SizedBox(height: 24),

                      // 🔘 BOUTON COMMANDER
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: CustomButton(
                          text: "Commander",
                          type: ButtonType.secondary, // 👈 background secondary
                          onPressed: () {
                            // Logique commande plus tard
                            AppSnackBars.showSuccess(
                              context,
                              "Commande bientôt disponible 🚀",
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
