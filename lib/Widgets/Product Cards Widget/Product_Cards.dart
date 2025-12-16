import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Models/Product Card/Product_Model.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.6,
      child: Card(
        color: Color(0XFFfd9139),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: Color(0XFFfd9139),
            width: 3,
          ),
        ),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.all(8),
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  child: Image.network(
                    product.image,
                    height:screenHeight*0.15,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.jost(fontWeight: FontWeight.w600,color:Colors.white,fontSize: screenHeight*0.02),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "₹ ${product.price}",
                    style: GoogleFonts.jost(fontWeight: FontWeight.w500,color:Colors.white,fontSize: screenHeight*0.016),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


