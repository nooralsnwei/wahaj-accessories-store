import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import '../constants/app_colors.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب الـ Provider السحابي
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primaryBlack,
        title: const Text(
          "المفضلة السحابية",
          style: TextStyle(
            color: AppColors.gold,
          ),
        ),
      ),
      body: favoriteProvider.favorites.isEmpty
          ? const Center(
              child: Text(
                "لا توجد منتجات بالمفضلة حالياً.\nاضغطي على القلب في المنتجات لتظهر هنا سحابياً!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            )
          : ListView.builder(
              itemCount: favoriteProvider.favorites.length,
              itemBuilder: (context, index) {
                final product = favoriteProvider.favorites[index];

                return Card(
                  color: AppColors.secondaryBlack,
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.asset(
                      product.image,
                      width: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.image_not_supported,
                          color: Colors.white),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    subtitle: Text(
                      "${product.price} ريال",
                      style: const TextStyle(
                        color: AppColors.gold,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        // الحذف الفوري من قاعدة البيانات السحابية
                        favoriteProvider.toggleFavorite(product);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "تمت إزالة المنتج من المفضلة سحابياً",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
