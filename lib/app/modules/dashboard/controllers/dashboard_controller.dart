import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_ietech/app/constants/app_icons.dart';

class CategoryItem {
  const CategoryItem(this.label, this.assetPath);
  final String label;
  final String assetPath;
}

class ProviderItem {
  const ProviderItem({
    required this.name,
    required this.services,
    required this.distanceKm,
    required this.rating,
    required this.avatarColor,
    this.initial,
  });
  final String name;
  final String services;
  final double distanceKm;
  final double rating;
  final Color avatarColor;
  final String? initial;
}

class DashboardController extends GetxController {
  final searchController = TextEditingController();

  final locationText = 'no 30, calmday str, Lekki phase I'.obs;
  final userInitial = 'J'.obs;

  late final List<CategoryItem> categories;
  late final List<ProviderItem> providers;

  @override
  void onInit() {
    super.onInit();
    categories = const [
      CategoryItem('Hair', AppIcons.hair),
      CategoryItem('Nails', AppIcons.nails),
      CategoryItem('Makeup', AppIcons.makeup),
      CategoryItem('Lashes & Brows', AppIcons.lashesBrows),
    ];
    providers = [
      ProviderItem(
        name: 'Viva Salon',
        services: 'Wigs · Makeup · Nails · Lashes & Brows',
        distanceKm: 8,
        rating: 4.5,
        avatarColor: Colors.teal.shade200,
        initial: 'V',
      ),
      ProviderItem(
        name: "Dadi's Makeover",
        services: 'Makeup · Nails · Hair',
        distanceKm: 12,
        rating: 4.8,
        avatarColor: Colors.orange.shade200,
        initial: 'D',
      ),
      ProviderItem(
        name: 'Glow Studio',
        services: 'Lashes · Brows · Makeup',
        distanceKm: 3.5,
        rating: 4.2,
        avatarColor: Colors.purple.shade200,
        initial: 'G',
      ),
    ];
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
