import 'package:flutter/cupertino.dart';

class Category extends StatelessWidget {
  final String images;
  const Category({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(image: AssetImage(images))
      ),
    );//
  }
}
