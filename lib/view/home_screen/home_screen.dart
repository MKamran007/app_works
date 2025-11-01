import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../res/color/color.dart';
import '../../../res/components/input_text_field/input_text_field.dart';
import '../../data/response/status.dart';
import '../../res/components/service_card/service_card.dart';
import '../../res/image/image.dart';
import '../../utils/routes/route_name.dart';
import '../../utils/utils.dart';
import '../../view_model/controllers/fetch_service_controller/fetch_service_controller.dart';
import '../../view_model/controllers/home_controller/home_controller.dart';
import '../category_services_screen/category_services_screen.dart';
import '../view_beautician_screen/view_beautician_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  HomeController homeController = Get.put(HomeController());

  FetchServicesController fetchServicesController = Get.put(FetchServicesController());

  @override
  void initState() {
    super.initState();
    fetchServicesController.searchController.addListener(() {
      final query = fetchServicesController.searchController.text.trim();
      if (query.isNotEmpty) {
        filterServices(query);
      } else {
        /// Reset to full employee list when search is cleared
        fetchServicesController.filteredServices.assignAll(fetchServicesController.allServices ?? []);
      }
    });
  }


  void filterServices(String query) {
    final allServices = fetchServicesController.allServices;
    final filtered = allServices.where((service) {
      final nameMatch = service.name.toLowerCase().contains(query.toLowerCase());
      final categoryMatch = service.primaryService.category.toLowerCase().contains(query.toLowerCase());
      final addressMatch = service.address.toLowerCase().contains(query.toLowerCase());
      return nameMatch || categoryMatch || addressMatch;
    }).toList();
    fetchServicesController.filteredServices.assignAll(filtered);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(AppImages.icAppLogo, height: height * 0.05),
                      SizedBox(width: width * 0.03),
                      Text(
                        "Glam And Go",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.urbanist(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.messagesMainScreen);
                    },
                    child: Image.asset(AppImages.chatIcon, height: height * 0.035),
                  ),
                ],
              ),
              InputTextField(
                label: "",
                myController: fetchServicesController.searchController,
                focusNode: fetchServicesController.searchFocusNode,
                onFieldSubmittedValue: (value){},
                onChanged: (value){

                },
                keyBoardType: TextInputType.emailAddress,
                obscureText: false,
                hint: " Search for Beauticians",
                onValidator: (value){
                  return null;
                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * .03),
                      Text(
                        "Categories",
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTextTextColor,
                        ),
                      ),
                      SizedBox(height: height * .02),
                      SizedBox(
                        height: height * 0.14,
                        child: Obx(
                              () => ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: homeController.services.length,
                            itemBuilder: (context, index) {
                              final service = homeController.services[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: GestureDetector(
                                  onTap: () {
                                    // Navigate to category screen
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CategoryServicesScreen(
                                          categoryName: service["label"]!,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 55,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          color: AppColors.containerBgColor,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Center(
                                          child: Image.asset(service["icon"]!, height: 40),
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        service["label"]!,
                                        style: GoogleFonts.montserrat(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryTextTextColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      // "Browse" Text
                      Text(
                        "Browse",
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTextTextColor,
                        ),
                      ),
                      SizedBox(height: height * .02),
                      // Vertical ListView for Services
                      Obx(() {
                        switch (fetchServicesController.rxRequestStatus.value) {
                          case Status.LOADING:
                            return ListView.builder(
                              itemCount: 10,
                              shrinkWrap: true,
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
                            return Text(fetchServicesController.error.value.toString());
                          case Status.COMPLETE:
                            if(fetchServicesController.allServices.isEmpty){
                              return Center(
                                child: Text('No Services yet...',
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xff575353),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              );
                            }else{
                              return fetchServicesController.filteredServices.isNotEmpty
                                ? ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: fetchServicesController.allServices.length,
                              itemBuilder: (context, index) {
                                final data = fetchServicesController.allServices[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: GestureDetector(
                                    onTap: (){
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ViewBeauticianScreen(index: index),
                                        ),
                                      );
                                    },
                                    child: ServiceCard(
                                      imageUrl: AppImages.servicesImg,
                                      name: data.name.toString(),
                                      specialty: data.primaryService.category,
                                      serviceRange: "25-100 Dinars",
                                      location: data.address,
                                      discount: Utils().calculateDiscountPercentage(data.primaryService.price, data.primaryService.discount),
                                      rating: double.parse(fetchServicesController.calculateAverageRating(data.reviews).toStringAsFixed(1)),
                                      totalReview: data.reviews.length.toString(),
                                    ),
                                  ),
                                );
                              },
                            )
                                : Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 20),
                                    Text(
                                      'We couldn\'t find what you\'re looking for',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: AppColors.secondaryTextColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                                              );
                            }
                        }
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

