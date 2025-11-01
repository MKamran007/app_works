import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../res/color/color.dart';
import '../../../res/components/input_text_field/input_text_field.dart';
import '../../../res/components/round_button/round_button.dart';
import '../../../utils/routes/route_name.dart';
import '../../../view_model/controllers/auth_controller/auth_controller.dart';

class ForgotPassScreen extends StatefulWidget {
  const ForgotPassScreen({super.key});

  @override
  State<ForgotPassScreen> createState() => _ForgotPassScreenState();
}

class _ForgotPassScreenState extends State<ForgotPassScreen> {

  AuthController authController = Get.put(AuthController());
  final _keyForm = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(color: AppColors.primaryTextTextColor),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: ShaderMask(
                  shaderCallback: (bounds) => AppColors.textGradient.createShader(bounds),
                  child: Text(
                    'Forgot Password',
                    style: GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.whiteColor),
                  ),
                ),
              ),
              Form(
                key: _keyForm,
                child: Padding(
                  padding: EdgeInsets.only(top: height * .02, bottom:  height * 0.01),
                  child: Column(
                    children: [
                      InputTextField(
                        label: "Email",
                        myController: authController.forgotEmailController,
                        focusNode: authController.forgotEmailFocusNode,
                        onFieldSubmittedValue: (value){},
                        onChanged: (value){
                          authController.userNotExistErrorMessage.value = '';
                        },
                        keyBoardType: TextInputType.emailAddress,
                        obscureText: false,
                        hint: "Enter Email",
                        onValidator: (value){
                          return value.isEmpty ? "Enter email" : null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // Obx(
              //       () => Visibility(
              //     visible: authController.userNotExistErrorMessage.value.isNotEmpty,
              //     child: Container(
              //       child: authController.userNotExistErrorMessage.value.isNotEmpty
              //           ? ErrorMessageWidget(
              //         message: authController.userNotExistErrorMessage.value,
              //         icon: Icons.error_outline_outlined,
              //         color: AppColors.alertColor,
              //       )
              //           : null,
              //     ),
              //   ),
              // ),
              SizedBox(height: height * .05),
              Obx(()=> RoundButton(
                    title: "Send to Email",
                    loading: authController.loading.value,
                    onPress: (){
                      Map data = {
                        'email': authController.forgotEmailController.text.toString(),
                      };

                      if (_keyForm.currentState!.validate()) {
                        authController.forgotPassword();
                      }
                    }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

