import 'dart:math';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotted/flutter_dotted.dart';
import 'package:get/get.dart';
import 'package:app_works/res/image/image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../res/color/color.dart';
import '../../res/components/input_text_field/input_text_field.dart';
import '../../res/components/round_button/round_button.dart';
import '../../view_model/controllers/services_controller/services_controller.dart';
import 'components/add_toggle_switch.dart';

class AddServicesScreen extends StatefulWidget {
  const AddServicesScreen({super.key});

  @override
  State<AddServicesScreen> createState() => _AddServicesScreenState();
}

class _AddServicesScreenState extends State<AddServicesScreen> {
  ServicesController servicesController = Get.put(ServicesController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Go Back",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        automaticallyImplyLeading: true,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: height * .03),
              Text(
                "Personal",
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTextTextColor,
                ),
              ),
              SizedBox(height: height * .03),
              InputTextField(
                label: "Name",
                myController: servicesController.nameController,
                focusNode: servicesController.nameFocusNode,
                onFieldSubmittedValue: (value) {},
                onChanged: (value) {},
                keyBoardType: TextInputType.text,
                obscureText: false,
                hint: "Enter Name",
                onValidator: (value) {
                  return value.isEmpty ? "Enter your name" : null;
                },
              ),
              SizedBox(height: height * .02),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Text(
                  "Description",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              TextFormField(
                controller: servicesController.desController,
                focusNode: servicesController.desFocusNode,
                maxLines: 5,
                minLines: 5,
                obscureText: false,
                cursorColor: AppColors.primaryColor,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: AppColors.primaryTextTextColor,
                  fontWeight: FontWeight.w400,
                ),
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: 'Enter Short Description',
                  hintStyle: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.secondaryTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                  fillColor: AppColors.whiteColor,
                  filled: true,
                  isDense: true,
                  contentPadding: EdgeInsets.all(15),
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(
                        color: AppColors.textFieldDefaultFocus),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.secondaryColor),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.redColor),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                        color: AppColors.textFieldDefaultBorderColor),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
              ),
              SizedBox(height: height * .02),
              InputTextField(
                label: "Address",
                myController: servicesController.addressController,
                focusNode: servicesController.addressFocusNode,
                onFieldSubmittedValue: (value) {},
                onChanged: (value) {},
                keyBoardType: TextInputType.text,
                obscureText: false,
                hint: "Enter Address",
                onValidator: (value) {
                  return value.isEmpty ? "Enter your Address" : null;
                },
              ),
              SizedBox(height: height * .03),
              Text(
                "Services",
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTextTextColor,
                ),
              ),
              SizedBox(height: height * .02),

              // Primary Service Section
              GestureDetector(
                onTap: servicesController.togglePrimary,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Primary",
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryTextTextColor,
                          ),
                        ),
                        SizedBox(width: width * .03),
                        Icon(Icons.cancel, size: 18, color: Color(0xffFF8787))
                      ],
                    ),
                    Obx(() =>
                        Transform.rotate(
                          angle: servicesController.isPrimaryExpanded.value
                              ? (pi / 2)
                              : 0,
                          child: Icon(
                              Icons.arrow_forward_ios_outlined, size: 18),
                        )),
                  ],
                ),
              ),
              SizedBox(height: height * .02),
              Obx(() =>
                  Visibility(
                    visible: servicesController.isPrimaryExpanded.value,
                    child: FlutterDotted(
                      gap: 5,
                      strokeWidth: 2.0,
                      color: AppColors.secondaryColor,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Text(
                                "Service",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Obx(() => DropdownButtonHideUnderline(
                              child: DropdownButton2<String>(
                                isExpanded: true,
                                hint: Row(
                                  children: [
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        'Select Makeup',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: const Color(0xff9b9191),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                items: servicesController
                                    .makeupCategoryDropdown
                                    .map((String item) =>
                                    DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: const Color(0xff9b9191),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                    .toList(),
                                value: servicesController.selectedPrimaryCategoryValue.value.isNotEmpty ? servicesController.selectedPrimaryCategoryValue.value : null,
                                onChanged: (String? value) {
                                  if (value != null) {
                                    servicesController.selectedPrimaryCategoryValue.value = value;
                                  }
                                },
                                buttonStyleData: ButtonStyleData(
                                  height: height * 0.057,
                                  width: double.infinity,
                                  padding: EdgeInsets.only(left: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(8)),
                                    border: Border.all(color: AppColors
                                        .textFieldDefaultBorderColor),
                                    color: Colors.white,
                                  ),
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )),
                            SizedBox(height: height * .02),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Text(
                                "Description",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            TextFormField(
                              controller: servicesController.primaryDesController,
                              focusNode: servicesController.primaryDesFocusNode,
                              maxLines: 2,
                              minLines: 2,
                              obscureText: false,
                              cursorColor: AppColors.primaryColor,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: AppColors.primaryTextTextColor,
                                fontWeight: FontWeight.w400,
                              ),
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                hintText: 'Enter Short Description',
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.secondaryTextColor,
                                  fontWeight: FontWeight.w400,
                                ),
                                fillColor: AppColors.whiteColor,
                                filled: true,
                                isDense: true,
                                contentPadding: EdgeInsets.all(15),
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textFieldDefaultFocus),
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.secondaryColor),
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                ),
                                errorBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.redColor),
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textFieldDefaultBorderColor),
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                ),
                              ),
                            ),
                            SizedBox(height: height * .02),
                            InputTextField(
                              label: "Price",
                              myController: servicesController.priceController,
                              focusNode: servicesController.priceFocusNode,
                              onFieldSubmittedValue: (value) {},
                              onChanged: (value) {},
                              keyBoardType: TextInputType.number,
                              obscureText: false,
                              hint: "Enter price",
                              onValidator: (value) {
                                return value.isEmpty ? "Enter price" : null;
                              },
                            ),
                            InputTextField(
                              label: "Discount",
                              myController: servicesController.discountController,
                              focusNode: servicesController.discountFocusNode,
                              onFieldSubmittedValue: (value) {},
                              onChanged: (value) {},
                              keyBoardType: TextInputType.number,
                              obscureText: false,
                              hint: "Enter Discount",
                              onValidator: (value) {
                                return value.isEmpty ? "Enter Discount" : null;
                              },
                            ),
                            SizedBox(height: height * .015),
                            Center(
                              child: SizedBox(
                                width: width * 0.5,
                                child: RoundButton(
                                    title: "Add Sub Service",
                                    loading: false,
                                    onPress: () {
                                      servicesController.addPrimarySubService();
                                    }),
                              ),
                            ),
                            SizedBox(height: height * .015),
                          ],
                        ),
                      ),
                    ),
                  )),
              /// Sub-Services Section
              Obx(() =>
                  Column(
                    children: [
                      for (int index = 0; index <
                          servicesController.primarySubServices.length; index++)
                        _buildPrimarySubServiceWidget(context, index,
                            servicesController.primarySubServices[index]),
                    ],
                  )),

              SizedBox(height: height * .02),
              Column(children: [
                GestureDetector(
                  onTap: servicesController.toggleSecondary,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Secondary",
                            style: GoogleFonts.montserrat(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryTextTextColor,
                            ),
                          ),
                          SizedBox(width: width * .03),
                          Icon(Icons.warning, size: 18, color: Color(0xffFF8787))
                        ],
                      ),
                      Obx(() => Transform.rotate(
                        angle: servicesController.isSecondaryExpanded.value ? (pi / 2) : 0,
                        child: Icon(Icons.arrow_forward_ios_outlined, size: 18),
                      )),
                    ],
                  ),
                ),
                SizedBox(height: height * .02),
                Obx(() => Visibility(
                  visible: servicesController.isSecondaryExpanded.value,
                  child: Column(
                    children: [
                      FlutterDotted(
                        gap: 5,
                        strokeWidth: 2.0,
                        color: AppColors.secondaryColor,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 5),
                                child: Text(
                                  "Service",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppColors.primaryTextTextColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Obx(()=> DropdownButtonHideUnderline(
                                child: DropdownButton2<String>(
                                  isExpanded: true,
                                  hint: Row(
                                    children: [
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          'Select Makeup',
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: const Color(0xff9b9191),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  items:  servicesController.makeupCategoryDropdown
                                      .map((String item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: const Color(0xff9b9191),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )).toList(),
                                  value: servicesController.selectedSecondaryCategoryValue.value.isNotEmpty
                                      ? servicesController.selectedSecondaryCategoryValue.value
                                      : null,
                                  onChanged: (String? value) {
                                    if (value != null) {
                                      servicesController.selectedSecondaryCategoryValue.value = value;
                                    }
                                  },
                                  buttonStyleData: ButtonStyleData(
                                    height: height * 0.057,
                                    width: double.infinity,
                                    padding: EdgeInsets.only(left: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(8)),
                                      border: Border.all(color: AppColors.textFieldDefaultBorderColor),
                                      color: Colors.white,
                                    ),
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              )),
                              SizedBox(height: height * .02),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 5),
                                child: Text(
                                  "Description",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: AppColors.primaryTextTextColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              TextFormField(
                                controller: servicesController.secondaryDesController,
                                focusNode: servicesController.secondaryDesFocusNode,
                                maxLines: 2,
                                minLines: 2,
                                obscureText: false,
                                cursorColor: AppColors.primaryColor,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: AppColors.primaryTextTextColor,
                                  fontWeight: FontWeight.w400,
                                ),
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  hintText: 'Enter Short Description',
                                  hintStyle: GoogleFonts.inter(
                                    fontSize: 13,
                                    color: AppColors.secondaryTextColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  fillColor: AppColors.whiteColor,
                                  filled: true,
                                  isDense: true,
                                  contentPadding: EdgeInsets.all(15),
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.textFieldDefaultFocus),
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: AppColors.secondaryColor),
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                  ),
                                  errorBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(color: AppColors.redColor),
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.textFieldDefaultBorderColor),
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                  ),
                                ),
                              ),
                              SizedBox(height: height * .02),
                              InputTextField(
                                label: "Price",
                                myController: servicesController.secondaryPriceController,
                                focusNode: servicesController.secondaryPriceFocusNode,
                                onFieldSubmittedValue: (value){},
                                onChanged: (value){},
                                keyBoardType: TextInputType.number,
                                obscureText: false,
                                hint: "Enter price",
                                onValidator: (value){
                                  return value.isEmpty ? "Enter price" : null;
                                },
                              ),

                              InputTextField(
                                label: "Discount",
                                myController: servicesController.secondaryDiscountController,
                                focusNode: servicesController.secondaryDiscountFocusNode,
                                onFieldSubmittedValue: (value){},
                                onChanged: (value){},
                                keyBoardType: TextInputType.number,
                                obscureText: false,
                                hint: "Enter Discount",
                                onValidator: (value){
                                  return value.isEmpty ? "Enter Discount" : null;
                                },
                              ),
                              SizedBox(height: height * .015),
                              Center(
                                child: SizedBox(
                                  width: width * 0.5,
                                  child: RoundButton(
                                      title: "Add Sub Service",
                                      loading: false,
                                      onPress: () {
                                        servicesController.addSecondarySubService();
                                      }
                                  ),
                                ),
                              ),
                              SizedBox(height: height * .015),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
                /// Sub-Services Section
                Obx(() =>
                    Column(
                      children: [
                        for (int index = 0; index <
                            servicesController.secondarySubServices.length; index++)
                          _buildSecondarySubServiceWidget(context, index, servicesController.secondarySubServices[index]),
                      ],
                    )),
              ]),
              SizedBox(height: height * .05),
              Text(
                "Configure",
                style: GoogleFonts.montserrat(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTextTextColor,
                ),
              ),
              SizedBox(height: height * .025),
              AddToggleSwitchComponent(
                title: "Available for Appointment",
                switchValue: servicesController.appointmentAvailable,
                onToggle: (value) {
                  servicesController.appointmentAvailable.value = value;
                },
              ),
              SizedBox(height: height * 0.05),
              Obx(() =>
                  RoundButton(
                    title: "Confirm",
                    loading: servicesController.loading.value,
                    onPress: () {
                      if (servicesController.priceController.text.isEmpty ||
                          servicesController.discountController.text.isEmpty) {
                        _serviceEmptyDialog(context);
                      } else {
                        servicesController.userServices();
                      }
                    },
                  ),
              ),
              SizedBox(height: height * .05),
            ],
          ),
        ),
      ),
    );
  }

  /// Build individual sub-service widget
  Widget _buildPrimarySubServiceWidget(BuildContext context, int index, SubService subService) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    return Column(
      children: [
        SizedBox(height: height * .02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Sub-Service(${subService.index})",
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryTextTextColor,
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () {
                    servicesController.removePrimarySubService(index);
                  },
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: height * .01),
        FlutterDotted(
          gap: 5,
          strokeWidth: 2.0,
          color: AppColors.secondaryColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(
                    "Service",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.primaryTextTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    hint: Row(
                      children: [
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Select Makeup',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xff9b9191),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    items: servicesController.makeupCategoryDropdown
                        .map((String item) =>
                        DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xff9b9191),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ))
                        .toList(),
                    value: subService.category.isNotEmpty
                        ? subService.category
                        : null,
                    onChanged: (String? value) {
                      if (value != null) {
                        servicesController.primarySubServices[index].category = value;
                        servicesController.primarySubServices.refresh();
                      }
                    },
                    buttonStyleData: ButtonStyleData(
                      height: height * 0.057,
                      width: double.infinity,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        border: Border.all(
                            color: AppColors.textFieldDefaultBorderColor),
                        color: Colors.white,
                      ),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * .02),
                InputTextField(
                  label: "Price",
                  myController: subService.priceController,
                  focusNode: FocusNode(),
                  onFieldSubmittedValue: (value) {},
                  onChanged: (value) {},
                  keyBoardType: TextInputType.number,
                  obscureText: false,
                  hint: "Enter price",
                  onValidator: (value) {
                    return value.isEmpty ? "Enter price" : null;
                  },
                ),
                InputTextField(
                  label: "Discount",
                  myController: subService.discountController,
                  focusNode: FocusNode(),
                  onFieldSubmittedValue: (value) {},
                  onChanged: (value) {},
                  keyBoardType: TextInputType.number,
                  obscureText: false,
                  hint: "Enter Discount",
                  onValidator: (value) {
                    return value.isEmpty ? "Enter Discount" : null;
                  },
                ),
                SizedBox(height: height * .015),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecondarySubServiceWidget(BuildContext context, int index, SubService subService) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;

    return Column(
      children: [
        SizedBox(height: height * .02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Sub-Service(${subService.index})",
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryTextTextColor,
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () {
                    servicesController.removeSecondarySubService(index);
                  },
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: height * .01),
        FlutterDotted(
          gap: 5,
          strokeWidth: 2.0,
          color: AppColors.secondaryColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(
                    "Service",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.primaryTextTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    hint: Row(
                      children: [
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Select Makeup',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xff9b9191),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    items: servicesController.makeupCategoryDropdown
                        .map((String item) =>
                        DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xff9b9191),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ))
                        .toList(),
                    value: subService.category.isNotEmpty
                        ? subService.category
                        : null,
                    onChanged: (String? value) {
                      if (value != null) {
                        servicesController.secondarySubServices[index].category = value;
                        servicesController.secondarySubServices.refresh();
                      }
                    },
                    buttonStyleData: ButtonStyleData(
                      height: height * 0.057,
                      width: double.infinity,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        border: Border.all(
                            color: AppColors.textFieldDefaultBorderColor),
                        color: Colors.white,
                      ),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * .02),
                InputTextField(
                  label: "Price",
                  myController: subService.priceController,
                  focusNode: FocusNode(),
                  onFieldSubmittedValue: (value) {},
                  onChanged: (value) {},
                  keyBoardType: TextInputType.number,
                  obscureText: false,
                  hint: "Enter price",
                  onValidator: (value) {
                    return value.isEmpty ? "Enter price" : null;
                  },
                ),
                InputTextField(
                  label: "Discount",
                  myController: subService.discountController,
                  focusNode: FocusNode(),
                  onFieldSubmittedValue: (value) {},
                  onChanged: (value) {},
                  keyBoardType: TextInputType.number,
                  obscureText: false,
                  hint: "Enter Discount",
                  onValidator: (value) {
                    return value.isEmpty ? "Enter Discount" : null;
                  },
                ),
                SizedBox(height: height * .015),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _serviceEmptyDialog(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).pop();
                  },
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.cancel, color: Color(0xff808080), size: 27,),
                  ),
                ),
                Image.asset(AppImages.crossIcon, height: height * 0.12,),
                SizedBox(height: height * 0.01),
                Text("Notice",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Text("Primary Services needs to be filled before continuing moving towards the next step",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: AppColors.primaryTextTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: height * 0.023),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: height * 0.055,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xffBD42DB))
                        ),
                        child: Center(
                          child: Text(
                            "Close",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.primaryTextTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.015),
                    GestureDetector(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: height * 0.055,
                        width: width * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: AppColors.textGradient,
                        ),
                        child: Center(
                          child: Text(
                            "Confirmed",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}