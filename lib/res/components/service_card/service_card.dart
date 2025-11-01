import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../color/color.dart';

class ServiceCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String specialty;
  final String serviceRange;
  final String location;
  final String totalReview;
  final String discount;
  final double rating;

  const ServiceCard({
    super.key,
    required this.imageUrl,
    required this.specialty,
    required this.name,
    required this.serviceRange,
    required this.location,
    required this.totalReview,
    required this.discount,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xffDCDCDC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // **Image Section**
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: Image.asset(
              imageUrl,
              fit: BoxFit.cover,
              width: width,
              height: height * 0.25,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.error),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.montserrat(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryTextTextColor,
                      ),
                    ),
                    Row(
                      children: [
                        ...List.generate(5, (index) {
                          if (index < rating.floor()) {
                            return Icon(Icons.star, color: Colors.orange, size: 18);
                          } else if (index < rating) {
                            return Icon(Icons.star_half, color: Colors.orange, size: 18);
                          } else {
                            return Icon(Icons.star_border, color: Colors.orange, size: 18);
                          }
                        }),
                        SizedBox(width: 5),
                        Text(
                          "$rating ($totalReview)",
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryTextTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: height * .015),

                Row(
                  children: [
                    Text(
                      "Specialty: ",
                      style: GoogleFonts.montserrat(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 11, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFBD42DB), Color(0xFF6443A3)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        specialty,
                        style: GoogleFonts.montserrat(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * .015),

                // **Service Range**
                Text(
                  "Service Range: $serviceRange",
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryTextColor,
                  ),
                ),
                SizedBox(height: height * .013),

                // **Location**
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: AppColors.primaryColor, size: 16),
                        SizedBox(width: width * .007),
                        Text(
                          location,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 11, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFBD42DB), Color(0xFF6443A3)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        "upto $discount% off",
                        style: GoogleFonts.montserrat(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),

                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
