import 'package:flutter/material.dart';
import 'package:hamila_electro/core/constants/text_styles.dart';
import 'package:hamila_electro/models/product.dart';
import 'package:hamila_electro/widgets/custom_button.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.all(6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Column(
            children: [
              // ───────── IMAGE (hauteur fixe = anti overflow) ─────────
              SizedBox(
                height: 110,
                width: double.infinity,
                child: product.imageUrl.isNotEmpty
                    ? Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                )
                    : _buildPlaceholderImage(),
              ),

              // ───────── CONTENU ─────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nom produit
                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.h2
                      ),

                      const SizedBox(height: 4),

                      // Prix
                      Text(
                        "${product.price.toStringAsFixed(0)} GNF",
                        style: AppTextStyles.body,

                      ),

                      const Spacer(),

                      // ───────── BOUTON VOIR ─────────
                      SizedBox(
                        height: 36,
                        child: CustomButton(
                          onPressed: product.stock > 0 ? onTap : null,
                          text: product.stock > 0 ? "Voir détails" : "Indisponible",
                          type: ButtonType.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────── Image de secours ─────────
  Widget _buildPlaceholderImage() {
    return Container(
      color: Colors.grey[200],
      child: const Center(
        child: Icon(
          Icons.image_not_supported,
          size: 40,
          color: Colors.grey,
        ),
      ),
    );
  }
}
