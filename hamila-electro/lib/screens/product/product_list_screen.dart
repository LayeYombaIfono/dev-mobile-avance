import 'package:flutter/material.dart';
import 'package:hamila_electro/core/routes/app_routes.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../providers/product_provider.dart';
import '../../widgets/product_card.dart';

class ProductListScreen extends StatefulWidget {
  final String categoryId;
  final String categoryName;

  const ProductListScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    // Les produits sont déjà chargés par le ProductProvider dans le HomeScreen
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    // Utilisation de categoryId au lieu de categoryName pour la récupération
    final products = productProvider.getProductsByCategory(widget.categoryId);

    return Scaffold(
      backgroundColor: AppColors.thirdly,
      appBar: AppBar(
        backgroundColor: AppColors.thirdly,
        elevation: 0,
        title: Text(widget.categoryName, style: AppTextStyles.h2),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Builder(
          builder: (_) {
            if (productProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (productProvider.error != null) {
              return Center(child: Text(productProvider.error!));
            }

            if (products.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inventory_2_outlined, size: 50, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(
                      'Aucun produit disponible dans cette catégorie',
                      style: AppTextStyles.body.copyWith(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    // Navigation vers la page de détail du produit
                    Navigator.pushNamed(
                      context,
                      AppRoutes.productDetail,
                      arguments: product,
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
