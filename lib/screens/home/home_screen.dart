
import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Teranga Livraison',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
                 child: Column(
                children: [
                  Image.asset(
                    'assets/modou.png', 
                    height: 100,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Bienvenue sur Teranga Livraison !',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Vos repas et colis livrés avec hospitalité sénégalaise 🇸🇳',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildHomeCard(
                    context,
                    title: 'Passer une commande',
                    icon: Icons.fastfood_outlined,
                    color: AppColors.secondary,
                    route: AppRoutes.commande,
                  ),
                  const SizedBox(height: 16),
                  _buildHomeCard(
                    context,
                    title: 'Suivre ma livraison',
                    icon: Icons.delivery_dining_outlined,
                    color: AppColors.primary,
                    route: AppRoutes.tracking,
                  ),
                  const SizedBox(height: 16),
                  _buildHomeCard(
                    context,
                    title: 'Mon profil',
                    icon: Icons.person_outline,
                    color: Colors.blueGrey,
                    route: AppRoutes.login,) 
                ],
              ),
            ),

            const SizedBox(height: 30),

            
            Center(
              child: Text(
                '© 2025 Teranga Livraison - Tous droits réservés',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  
  Widget _buildHomeCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required String route}) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 18),
          ],
        ),
      ),
    );
  }
}

