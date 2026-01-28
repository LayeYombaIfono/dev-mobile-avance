import 'package:flutter/material.dart';
import 'package:hamila_electro/widgets/custom_button.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../models/product.dart';
import '../../providers/category_provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Utiliser addPostFrameCallback pour éviter les erreurs de build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    try {
      // Charger d'abord les catégories
      await Provider.of<CategoryProvider>(context, listen: false).loadCategories();
      
      // Puis charger les produits
      await Provider.of<ProductProvider>(context, listen: false).loadProducts();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors du chargement des données: $e')),
        );
      }
    }
  }

  // Méthode pour construire une section de catégorie
  Widget _buildCategorySection(
    String title,
    List<Product> products,
    BuildContext context,
  ) {
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                width: 180,
                margin: const EdgeInsets.only(right: 16),
                child: ProductCard(
                  key: ValueKey('product-${product.id}'),
                  product: product,
                  onTap: product.stock > 0 ? () {
                    // Navigation vers la page de détail du produit
                    Navigator.pushNamed(
                      context,
                      AppRoutes.productDetail,
                      arguments: {
                        'productId': product.id,
                        'productName': product.name,
                      },
                    );
                  } : null,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // Méthode pour construire le carrousel d'images
  Widget _buildImageCarousel() {
    final List<String> carouselImages = [
      'assets/images/ampoule.jpg',
      'assets/images/cable.jpg',
      'assets/images/disjoncteur.jpg',
    ];
    
    final PageController _pageController = PageController(viewportFraction: 0.9);
    int _currentPage = 0;
    
    // Animation automatique du carrousel
    void _startAutoPlay() {
      Future.delayed(const Duration(seconds: 3), () {
        if (_pageController.hasClients) {
          int nextPage = _currentPage + 1;
          if (nextPage >= carouselImages.length) {
            nextPage = 0;
          }
          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
          _startAutoPlay();
        }
      });
    }
    
    // Démarrer l'animation après le premier rendu
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoPlay();
    });
    
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageController,
            itemCount: carouselImages.length,
            onPageChanged: (index) {
              _currentPage = index;
            },
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.3)).clamp(0.8, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 180,
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      carouselImages[index],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(
            carouselImages.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _currentPage == index ? 20.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                color: _currentPage == index 
                    ? AppColors.primary
                    : Colors.grey[400],
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    if (productProvider.isLoading || categoryProvider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (productProvider.error?.isNotEmpty == true ||
        categoryProvider.error?.isNotEmpty == true) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              productProvider.error?.isNotEmpty == true
                  ? productProvider.error!
                  : categoryProvider.error?.isNotEmpty == true
                  ? categoryProvider.error!
                  : 'Une erreur inconnue est survenue',
              style: const TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.thirdly,
      appBar: AppBar(
        backgroundColor: AppColors.thirdly,
        iconTheme: const IconThemeData(color: AppColors.textPlaceholder),
        elevation: 0,
        title: const Text("Hamila Electro", style: AppTextStyles.h2),
        actions: [
          // Icône Panier
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: AppColors.textPlaceholder),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.pannier);
            },
          ),
          // Icône Favoris
          IconButton(
            icon: const Icon(Icons.favorite, color: AppColors.primary),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.favorites);
            },
          ),
          // Icône Profil
          IconButton(
            icon: const Icon(Icons.person, color: AppColors.textPlaceholder),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Carrousel d'images
              _buildImageCarousel(),

              // Section Catégories
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Center(
                  child: Text(
                    "Nos Catégories",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              if (categoryProvider.categories.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32.0),
                  child: Center(child: Text("Aucune catégorie disponible")),
                ),

              if (categoryProvider.categories.isNotEmpty)
                SizedBox(
                  height: 400, // Hauteur augmentée
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 colonnes pour plus d'espace
                      childAspectRatio: 0.85, // Format plus carré
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: categoryProvider.categories.length,
                    itemBuilder: (context, index) {
                      final category = categoryProvider.categories[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.products,
                            arguments: {
                              'categoryId': category.id,
                              'categoryName': category.name,
                            },
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Image
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    color: Colors.grey[100],
                                    child: category.image.isNotEmpty
                                        ? Image.network(
                                            category.image,
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            height: double.infinity,
                                            errorBuilder: (context, error, stackTrace) => 
                                                const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                                          )
                                        : const Icon(Icons.category, size: 40, color: Colors.grey),
                                  ),
                                ),
                              ),
                              // Nom de la catégorie
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                                child: Text(
                                  category.name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              // Bouton Voir plus
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                                child: CustomButton(
                                  type: ButtonType.secondary,
                                  text: 'Voir plus',
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.products,
                                      arguments: {
                                        'categoryId': category.id,
                                        'categoryName': category.name,
                                      },
                                    );
                                  },

                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 30),

              // Section des nouveaux produits
              if (productProvider.popularProducts.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.only(top: 24.0, bottom: 16.0),
                  child: Center(
                    child: Text(
                      'Nouveautés',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                _buildCategorySection(
                  '',
                  productProvider.popularProducts.take(5).toList(), // Limiter à 5 produits
                  context,
                ),
              ],

              // Sections par catégorie
              ...categoryProvider.categories.map((category) {
                final categoryProducts = productProvider.getProductsByCategory(category.id);
                if (categoryProducts.isEmpty) return const SizedBox.shrink();
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 24.0, bottom: 16.0, left: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              category.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.products,
                                arguments: {
                                  'categoryId': category.id,
                                  'categoryName': category.name,
                                },
                              );
                            },
                            child: const Text('Voir tout'),
                          ),
                        ],
                      ),
                    ),
                    _buildCategorySection('', categoryProducts.take(5).toList(), context),
                  ],
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
