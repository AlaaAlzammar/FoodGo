import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_project/globals/app_color.dart';
import 'package:my_project/widgets/app_image.dart';
import 'package:my_project/widgets/customText.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    this.onAdd,
    this.onMin,
    this.onRemove,
    required this.number,
  });
  final String image, text, desc;
  final int number;

  final Function()? onAdd;
  final Function()? onMin;
  final Function()? onRemove;

  Widget _roundButton(IconData icon, Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 16,
        backgroundColor: AppColors.primary,
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            AppImage(image: image, width: 90, height: 90),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Customtext(text: text, size: 18, weight: FontWeight.w600),
                  const SizedBox(height: 6),
                  Customtext(text: '\$ $desc', size: 16),
                ],
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    _roundButton(CupertinoIcons.minus, onMin),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Customtext(
                        text: number.toString(),
                        weight: FontWeight.w700,
                        size: 18,
                      ),
                    ),
                    _roundButton(CupertinoIcons.add, onAdd),
                  ],
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    width: 110,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.primary,
                    ),
                    child: const Center(
                      child: Customtext(text: 'Remove', color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
