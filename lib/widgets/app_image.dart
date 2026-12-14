import 'package:flutter/material.dart';
import 'package:image_network/image_network.dart';

/// Shows an image from a network URL, a bundled asset ("assets/..."),
/// or a built-in icon ("icon:fries") used by the offline demo data.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.image,
    required this.width,
    required this.height,
  });
  final String image;
  final double width;
  final double height;

  static const Map<String, (IconData, Color)> _icons = {
    'onion': (Icons.radio_button_checked, Color(0xFF9C4DCC)),
    'pickles': (Icons.spa, Color(0xFF558B2F)),
    'bacon': (Icons.kebab_dining, Color(0xFFC62828)),
    'cheese': (Icons.change_history, Color(0xFFFFB300)),
    'fries': (Icons.fastfood, Color(0xFFF9A825)),
    'salad': (Icons.eco, Color(0xFF43A047)),
    'drink': (Icons.local_drink, Color(0xFF1E88E5)),
    'rings': (Icons.donut_large, Color(0xFFEF6C00)),
  };

  @override
  Widget build(BuildContext context) {
    if (image.startsWith('assets/')) {
      return Image.asset(image, width: width, height: height, fit: BoxFit.contain);
    }
    if (image.startsWith('icon:')) {
      final entry = _icons[image.substring(5)] ?? (Icons.restaurant, Colors.grey);
      return SizedBox(
        width: width,
        height: height,
        child: Center(
          child: Icon(entry.$1, color: entry.$2, size: height * 0.55),
        ),
      );
    }
    return ImageNetwork(image: image, width: width, height: height);
  }
}
