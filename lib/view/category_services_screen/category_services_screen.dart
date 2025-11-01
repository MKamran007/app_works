import 'package:app_works/res/image/image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../data/response/status.dart';
import '../../res/color/color.dart';
import '../../res/components/service_card/service_card.dart';
import '../../utils/utils.dart';
import '../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';
import '../view_beautician_screen/view_beautician_screen.dart';

class CategoryServicesScreen extends StatefulWidget {
  final String categoryName;

  const CategoryServicesScreen({
    super.key,
    required this.categoryName,
  });

  @override
  State<CategoryServicesScreen> createState() => _CategoryServicesScreenState();
}

class _CategoryServicesScreenState extends State<CategoryServicesScreen> {
  FetchServicesController fetchServicesController = Get.find<FetchServicesController>();

  @override
  void initState() {
    super.initState();
    // Filter services after the frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchServicesController.filterServicesByCategory(widget.categoryName);
    });
  }

  @override
  void dispose() {
    // Clear category filters when leaving the screen
    fetchServicesController.clearCategoryFilters();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primaryTextTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.categoryName,
          style: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Obx(() {
            switch (fetchServicesController.rxRequestStatus.value) {
              case Status.LOADING:
                return ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Shimmer.fromColors(
                        baseColor: Colors.blueGrey.withOpacity(0.4),
                        highlightColor: Colors.blueGrey.withOpacity(0.06),
                        child: SizedBox(
                          height: height * 0.35,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );

              case Status.ERROR:
                return Center(
                  child: Text(
                    fetchServicesController.error.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.redColor,
                    ),
                  ),
                );

              case Status.COMPLETE:
              // Use categoryFilteredServices instead of filteredServices
                if (fetchServicesController.categoryFilteredServices.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: AppColors.secondaryTextColor.withOpacity(0.5),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'No services found in this category',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.secondaryTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: fetchServicesController.categoryFilteredServices.length,
                  itemBuilder: (context, index) {
                    final data = fetchServicesController.categoryFilteredServices[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          // Find the original index in allServices
                          int originalIndex = fetchServicesController.allServices
                              .indexWhere((service) => service.name == data.name);

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ViewBeauticianScreen(
                                index: originalIndex >= 0 ? originalIndex : index,
                              ),
                            ),
                          );
                        },
                        child: ServiceCard(
                          imageUrl: AppImages.servicesImg,
                          name: data.name.toString(),
                          specialty: data.primaryService.category,
                          serviceRange: "25-100 Dinars",
                          location: data.address,
                          discount: Utils().calculateDiscountPercentage(
                            data.primaryService.price,
                            data.primaryService.discount,
                          ),
                          rating: double.parse(
                            fetchServicesController
                                .calculateAverageRating(data.reviews)
                                .toStringAsFixed(1),
                          ),
                          totalReview: data.reviews.length.toString(),
                        ),
                      ),
                    );
                  },
                );
            }
          }),
        ),
      ),
    );
  }
}