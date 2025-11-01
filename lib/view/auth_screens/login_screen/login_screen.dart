import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../res/color/color.dart';
import '../../../res/components/exist_app_dialog_box/exist_app_dialog_box.dart';
import '../../../res/components/input_text_field/input_text_field.dart';
import '../../../res/components/round_button/round_button.dart';
import '../../../res/image/image.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';
import '../../../view_model/controllers/auth_controller/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  AuthController authController = Get.put(AuthController());

  final _keyForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    return WillPopScope(
      onWillPop: () async {
        await Get.dialog(
          const ExitDialogBox(),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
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
                        'Login',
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
                              myController: authController.loginEmailController,
                              focusNode: authController.loginEmailFocusNode,
                              onFieldSubmittedValue: (value){
                                Utils.fieldFocusChange(context, authController.loginEmailFocusNode, authController.loginPasswordFocusNode);
                              },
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
                            SizedBox(height: height * 0.02),
                            Obx( ()=> InputTextField(
                                label: "Password",
                                myController: authController.loginPasswordController,
                                focusNode: authController.loginPasswordFocusNode,
                                onFieldSubmittedValue: (value){
                                },
                                onChanged: (value){
                                  authController.userNotExistErrorMessage.value = '';
                                },
                                keyBoardType: TextInputType.text,
                                obscureText: authController.obscureText.value,
                                obscuringCharacter: '*',
                                hint: "Enter Password",
                                // suffixIcon: authController.obscureText.value ? Icons.visibility_outlined : Icons.visibility_off,
                                // onSuffixIconPress: () {
                                //   authController.obscureText.value = !authController.obscureText.value;
                                // },
                                onValidator: (value){
                                  return value.isEmpty ? "Enter password" : null;
                                },
                              )),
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
                  Obx(
                      ()=> RoundButton(
                        title: "Login In",
                        loading: authController.loading.value,
                        onPress: (){
                          if (_keyForm.currentState!.validate()) {
                            authController.userLogin();
                          }
                        }
                    ),
                  ),
                  SizedBox(height: height * .04),
                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Not Registered? ",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff545454),
                            ),
                          ),
                          TextSpan(
                            text: "Sign up",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {
                              Navigator.pushNamed(context, RouteName.signupScreen);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: height * .02),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.forgotPassScreen);
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Forget password?",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xff545454),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

