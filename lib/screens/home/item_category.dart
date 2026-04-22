import 'package:flutter/material.dart';

class ItemCategory extends StatelessWidget {
  final String image, label;
  final Color color;
  const ItemCategory({
    super.key,
    required this.image,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        spacing: 3,
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),

            child: Image.asset("assets/icons/$image"),
          ),

          Text(label, style: TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
