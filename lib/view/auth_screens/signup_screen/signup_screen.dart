import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../res/color/color.dart';
import '../../../res/components/exist_app_dialog_box/exist_app_dialog_box.dart';
import '../../../res/components/input_text_field/input_text_field.dart';
import '../../../res/components/round_button/round_button.dart';
import '../../../utils/routes/route_name.dart';
import '../../../utils/utils.dart';
import '../../../view_model/controllers/auth_controller/auth_controller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  AuthController authController = Get.put(AuthController());

  final _keyForm = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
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
                      'Signup',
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
                          label: "Name",
                          myController: authController.nameController,
                          focusNode: authController.nameFocusNode,
                          onFieldSubmittedValue: (value){
                            Utils.fieldFocusChange(context, authController.nameFocusNode, authController.emailFocusNode);
                          },
                          onChanged: (value){
                            authController.userNotExistErrorMessage.value = '';
                          },
                          keyBoardType: TextInputType.emailAddress,
                          obscureText: false,
                          hint: "Enter name",
                          onValidator: (value){
                            return value.isEmpty ? "Enter your name" : null;
                          },
                        ),
                        SizedBox(height: height * 0.025),
                        InputTextField(
                          label: "Email",
                          myController: authController.emailController,
                          focusNode: authController.emailFocusNode,
                          onFieldSubmittedValue: (value){
                            Utils.fieldFocusChange(context, authController.emailFocusNode, authController.passwordFocusNode);
                          },
                          onChanged: (value){
                            authController.userNotExistErrorMessage.value = '';
                          },
                          keyBoardType: TextInputType.emailAddress,
                          obscureText: false,
                          hint: "Enter Email",
                          onValidator: (value){
                            return value.isEmpty ? "Enter Email" : null;
                          },
                        ),
                        SizedBox(height: height * 0.025),
                        Obx( ()=> InputTextField(
                          label: "Password",
                          myController: authController.passwordController,
                          focusNode: authController.passwordFocusNode,
                          onFieldSubmittedValue: (value){
                            Utils.fieldFocusChange(context, authController.passwordFocusNode, authController.confPasswordFocusNode);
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
                            return value.isEmpty ? "Enter Password" : null;
                          },
                        )),
                        SizedBox(height: height * 0.025),
                        Obx( ()=> InputTextField(
                          label: "Confirm Password",
                          myController: authController.confPasswordController,
                          focusNode: authController.confPasswordFocusNode,
                          onFieldSubmittedValue: (value){},
                          onChanged: (value){
                            authController.userNotExistErrorMessage.value = '';
                          },
                          keyBoardType: TextInputType.text,
                          obscureText: authController.obscureText.value,
                          obscuringCharacter: '*',
                          hint: "Enter Confirm Password",
                          onValidator: (value){
                            return value.isEmpty ? "Enter password" : null;
                          },
                        )),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * .05),
                Obx(
                    ()=> RoundButton(
                    title: "Sign Up",
                    loading: authController.loading.value,
                    onPress: (){
                      if (_keyForm.currentState!.validate()) {
                        if(authController.passwordController.text != authController.confPasswordController.text){
                          Utils.toastMessage("Conform password does not match, try again", AppColors.redColor);
                        }else{
                          authController.userRegister();
                        }
                      }
                    }
                  ),
                ),
                SizedBox(height: height * .05),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.loginScreen);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Already Registered ",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff545454),
                            ),
                          ),
                          TextSpan(
                            text: "Sign in",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {
                              Navigator.pushNamed(context, RouteName.loginScreen);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

