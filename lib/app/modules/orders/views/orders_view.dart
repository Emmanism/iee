import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:test_ietech/app/constants/colors.dart';

import '../controllers/orders_controller.dart';
import '../models/catalog_models.dart';

class OrdersView extends GetView<OrdersController> {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.signupBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 12.w, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Store',
                      style: GoogleFonts.lato(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                  Obx(
                    () {
                      final _ = controller.cartLines.length;
                      return _CartIconButton(
                        count: controller.cartTotalQuantity,
                        onTap: () => _openCartSheet(context),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
              child: _SearchField(
                onChanged: controller.setSearch,
              ),
            ),
            SizedBox(
              height: 40.h,
              child: Obx(
                () {
                  final selectedCat = controller.selectedCategory.value;
                  final filters = controller.categoryFilters;
                  return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  itemCount: filters.length,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    final label = filters[index];
                    final selected = selectedCat == label;
                    return FilterChip(
                      label: Text(
                        label,
                        style: GoogleFonts.lato(
                          fontSize: 12.sp,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                          color: selected
                              ? Colors.white
                              : AppColors.blackColor,
                        ),
                      ),
                      selected: selected,
                      onSelected: (_) => controller.setCategory(label),
                      backgroundColor: Colors.white,
                      selectedColor: AppColors.signupAccentRed,
                      checkmarkColor: Colors.white,
                      side: BorderSide(
                        color: selected
                            ? AppColors.signupAccentRed
                            : AppColors.borderColor,
                      ),
                      showCheckmark: false,
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                    );
                  },
                );
                },
              ),
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: Obx(() {
                final items = controller.visibleProducts;
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      'No products match your search.',
                      style: GoogleFonts.lato(
                        fontSize: 14.sp,
                        color: AppColors.signupMuted,
                      ),
                    ),
                  );
                }
                return GridView.builder(
                  padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.74,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return _ProductCard(product: items[index]);
                  },
                );
              }),
            ),
            Obx(
              () {
                final _ = controller.cartLines.length;
                return _CartSummaryBar(
                  quantity: controller.cartTotalQuantity,
                  subtotal: controller.cartSubtotal,
                  onTap: () => _openCartSheet(context),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openCartSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.58,
        minChildSize: 0.38,
        maxChildSize: 0.92,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.signupBackground,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              children: [
                SizedBox(height: 10.h),
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
                  child: Row(
                    children: [
                      Text(
                        'Your cart',
                        style: GoogleFonts.lato(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.blackColor,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: controller.cartLines.isEmpty
                            ? null
                            : () {
                                controller.clearCart();
                                Navigator.of(context).pop();
                              },
                        child: Text(
                          'Clear',
                          style: GoogleFonts.lato(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.signupAccentRed,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx(() {
                    final _ = controller.cartLines.length;
                    if (controller.cartLines.isEmpty) {
                      return Center(
                        child: Text(
                          'Add items from the catalog.',
                          style: GoogleFonts.lato(
                            fontSize: 14.sp,
                            color: AppColors.signupMuted,
                          ),
                        ),
                      );
                    }
                    return ListView.separated(
                      controller: scrollController,
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      itemCount: controller.cartLines.length,
                      separatorBuilder: (context, index) => Divider(
                        height: 1,
                        color: AppColors.borderColor,
                      ),
                      itemBuilder: (context, index) {
                        final line = controller.cartLines[index];
                        final product = controller.productById(line.productId);
                        if (product == null) return const SizedBox.shrink();
                        return _CartLineTile(
                          product: product,
                          quantity: line.quantity,
                          onIncrement: () =>
                              controller.incrementLine(product.id),
                          onDecrement: () =>
                              controller.decrementLine(product.id),
                          onRemove: () => controller.removeLine(product.id),
                        );
                      },
                    );
                  }),
                ),
                Obx(
                  () {
                    final _ = controller.cartLines.length;
                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          top: BorderSide(color: AppColors.borderColor),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtotal',
                                style: GoogleFonts.lato(
                                  fontSize: 14.sp,
                                  color: AppColors.iconColor,
                                ),
                              ),
                              Text(
                                _formatNaira(controller.cartSubtotal),
                                style: GoogleFonts.lato(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.blackColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          FilledButton(
                            onPressed: controller.cartLines.isEmpty
                                ? null
                                : () => Navigator.of(context).pop(),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.signupAccentRed,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                            ),
                            child: Text(
                              'Continue',
                              style: GoogleFonts.lato(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

String _formatNaira(double value) {
  final v = value.round();
  return '₦$v';
}

String _productInitial(String name) {
  if (name.isEmpty) return '?';
  return name[0].toUpperCase();
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final void Function(String) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        style: GoogleFonts.lato(
          fontSize: 14.sp,
          color: AppColors.blackColor,
        ),
        decoration: InputDecoration(
          hintText: 'Search products…',
          hintStyle: GoogleFonts.lato(
            fontSize: 14.sp,
            color: AppColors.signupMuted,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.iconColor,
            size: 22.sp,
          ),
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
        ),
      ),
    );
  }
}

class _CartIconButton extends StatelessWidget {
  const _CartIconButton({
    required this.count,
    required this.onTap,
  });

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(
            Icons.shopping_bag_outlined,
            size: 26.sp,
            color: AppColors.blackColor,
          ),
        ),
        if (count > 0)
          Positioned(
            right: 6.w,
            top: 6.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppColors.signupAccentRed,
                borderRadius: BorderRadius.circular(99),
              ),
              constraints: BoxConstraints(minWidth: 18.w),
              child: Text(
                count > 99 ? '99+' : '$count',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CartSummaryBar extends StatelessWidget {
  const _CartSummaryBar({
    required this.quantity,
    required this.subtotal,
    required this.onTap,
  });

  final int quantity;
  final double subtotal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 6,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: quantity > 0 ? onTap : null,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
          child: Row(
            children: [
              Icon(
                Icons.shopping_cart_outlined,
                color: quantity > 0
                    ? AppColors.signupAccentRed
                    : AppColors.signupMuted,
                size: 22.sp,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: quantity == 0
                    ? Text(
                        'Cart is empty',
                        style: GoogleFonts.lato(
                          fontSize: 14.sp,
                          color: AppColors.signupMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$quantity items in cart',
                            style: GoogleFonts.lato(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackColor,
                            ),
                          ),
                          Text(
                            _formatNaira(subtotal),
                            style: GoogleFonts.lato(
                              fontSize: 12.sp,
                              color: AppColors.iconColor,
                            ),
                          ),
                        ],
                      ),
              ),
              if (quantity > 0)
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.iconColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends GetView<OrdersController> {
  const _ProductCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(product.swatch),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  _productInitial(product.name),
                  style: GoogleFonts.lato(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.blackColor.withValues(alpha: 0.35),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              product.category.toUpperCase(),
              style: GoogleFonts.lato(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.signupMuted,
                letterSpacing: 0.4,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.blackColor,
                height: 1.2,
              ),
            ),
            SizedBox(height: 6.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _formatNaira(product.price),
                    style: GoogleFonts.lato(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.signupAccentRed,
                    ),
                  ),
                ),
                Obx(() {
                  final _ = controller.cartLines.length;
                  final q = controller.quantityInCart(product.id);
                  if (q == 0) {
                    return InkWell(
                      onTap: () => controller.addProduct(product),
                      borderRadius: BorderRadius.circular(10.r),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.signupAccentRed,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          'Add',
                          style: GoogleFonts.lato(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  }
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _QtyButton(
                        icon: Icons.remove_rounded,
                        onTap: () => controller.decrementLine(product.id),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Text(
                          '$q',
                          style: GoogleFonts.lato(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ),
                      _QtyButton(
                        icon: Icons.add_rounded,
                        onTap: () => controller.incrementLine(product.id),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.categoryCardBg,
      borderRadius: BorderRadius.circular(8.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Icon(icon, size: 18.sp, color: AppColors.blackColor),
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({
    required this.product,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final Product product;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final lineTotal = product.price * quantity;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: Color(product.swatch),
              borderRadius: BorderRadius.circular(10.r),
            ),
            alignment: Alignment.center,
            child: Text(
              _productInitial(product.name),
              style: GoogleFonts.lato(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.blackColor.withValues(alpha: 0.35),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lato(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blackColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  _formatNaira(lineTotal),
                  style: GoogleFonts.lato(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.signupAccentRed,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                onPressed: onRemove,
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(minWidth: 32.w, minHeight: 32.h),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: 20.sp,
                  color: AppColors.signupMuted,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _QtyButton(icon: Icons.remove_rounded, onTap: onDecrement),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: Text(
                      '$quantity',
                      style: GoogleFonts.lato(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _QtyButton(icon: Icons.add_rounded, onTap: onIncrement),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
