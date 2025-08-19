import 'package:final_exam/%20widgets/category.dart';
import 'package:final_exam/%20widgets/feature.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
          child: Column(
            children: [
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Deliver to', style: GoogleFonts.poppins(
                          fontSize:16,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          ),
                        ),
                        Text('Fussels lane, Colombo 06', style: GoogleFonts.poppins(
                          fontSize:20,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage('assets/images/60111.jpg'),
                    ),
                  ],
                ),
              ),// Starting Text and image
              SizedBox(height: 20,),
              Container(
                height: 170,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  image: DecorationImage(image: AssetImage("assets/images/60111.jpg")),
                ),
              ),//1st picture text
              SizedBox(height: 20,),
              Container(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Category(images: "assets/images/60111.jpg"),
                    SizedBox(width: 10,),
                    Category(images: "assets/images/60111.jpg"),
                    SizedBox(width: 10,),
                    Category(images: "assets/images/60111.jpg"),
                    SizedBox(width: 10,),
                    Category(images: "assets/images/60111.jpg"),
                  ],
                ),
              ), // Category part
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Feature Part",style: GoogleFonts.poppins(
                          fontSize:20,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),),
                        Text("See All",style: GoogleFonts.poppins(
                          fontSize:20,
                          color: Colors.green,
                          fontWeight: FontWeight.w300,
                        ),),
                      ],
                    ),
                    Divider(
                      color: Color(0xFFF7CBFD),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween ,
                      children: [
                        Feature(images: "assets/images/60111.jpg", name: "Sweet Corn", price: "Rs 250"),
                        Feature(images: "assets/images/60111.jpg", name: "Sweet Corn", price: "Rs 250"),
                      ],
                    )
                  ],
                ),
              ) // Feature Part
            ],
          ),
        ),
      ),
    );
  }
}
