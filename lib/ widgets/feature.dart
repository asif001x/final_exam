import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Feature extends StatelessWidget {
  final String images;
  final String name;
  final String price;
  const Feature({super.key, required this.images, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 100,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(image: AssetImage(images))
          ),
        ), //Picture

        Text(name,style: GoogleFonts.poppins(
          fontSize:15,
          color: Colors.black,
          fontWeight: FontWeight.w400,
        ),),
        Text(price,style: GoogleFonts.poppins(
          fontSize:10,
          color: Colors.black,
          fontWeight: FontWeight.w400,
        ),),
      ],
    )
    ;
  }
}
