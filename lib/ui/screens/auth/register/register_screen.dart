import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../../../core/utils/google_auth_utils.dart';
import '../../../../core/utils/size_utils.dart';
import '../../../../firebase_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../model/my_user.dart';
import '../../../../providers/app_theme_provider.dart';
import '../../../../providers/user_provider.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}




class _RegisterScreenState extends State<RegisterScreen> {
  var nameController = TextEditingController();

  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  var rePasswordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: height * 0.02
            ),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  spacing: height*0.02,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(themeProvider.isDark ?
                    AppAssets.logoDarkImage: AppAssets.logoLightImage),
                    Text(AppLocalizations.of(context)!.create_your_account,
                      style: Theme.of(context).textTheme.headlineSmall,),
                    CustomTextField(
                      borderColor: Theme.of(context).dividerColor,
                      filled: true,
                      controller: nameController,
                      validator: (text){
                        if(text == null || text.trim().isEmpty){
                          return "Please enter Name.";
                        }
                        return null ;
                      },
                      fillColor: themeProvider.isDark ? AppColors.darkInputColor:AppColors.whiteColor,
                      hintText: AppLocalizations.of(context)!.please_enter_name,
                      hintStyle: Theme.of(context).textTheme.bodyLarge,
                      prefixIcon: Icon(Icons.person,color:AppColors.lightGreyColor ,),
                    ),
                    CustomTextField(
                      borderColor: Theme.of(context).dividerColor,
                      filled: true,
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (text){
                        if(text == null || text.trim().isEmpty){
                          return "Please enter Email.";
                        }
                        final bool emailValid =
                        RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                            .hasMatch(emailController.text);

                        if(!emailValid){
                          return "Please enter a valid Email.";
                        }
                        return null ;
                      },
                      fillColor: themeProvider.isDark ? AppColors.darkInputColor:AppColors.whiteColor,
                      hintText: AppLocalizations.of(context)!.please_enter_email,
                      hintStyle: Theme.of(context).textTheme.bodyLarge,
                      prefixIcon: Icon(Icons.email_outlined,color:AppColors.lightGreyColor ,),
                    ),
                    CustomTextField(
                      borderColor: Theme.of(context).dividerColor,
                      filled: true,
                      controller: passwordController,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      validator: (text){
                        if(text == null || text.trim().isEmpty){
                          return "Please enter Password.";
                        }
                        if(text.length < 6){
                          return "Password should be at least 6 chars.";
                        }
                        return null ;
                      },
                      fillColor: themeProvider.isDark ? AppColors.darkInputColor:AppColors.whiteColor,
                      hintText: AppLocalizations.of(context)!.please_enter_password,
                      hintStyle: Theme.of(context).textTheme.bodyLarge,
                      prefixIcon: Icon(Icons.lock,color:AppColors.lightGreyColor ,),
                      suffixIcon: Icon(Icons.visibility_off_outlined,color:AppColors.lightGreyColor ,),
                    ),
                    CustomTextField(
                      borderColor: Theme.of(context).dividerColor,
                      filled: true,
                      controller: rePasswordController,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      validator: (text){
                        if(text == null || text.trim().isEmpty){
                          return "Please enter Password.";
                        }
                        if(text != passwordController.text){
                          return "Re-Password doesn't match Password.";
                        }
                        return null ;
                      },
                      fillColor: themeProvider.isDark ? AppColors.darkInputColor:AppColors.whiteColor,
                      hintText: AppLocalizations.of(context)!.please_enter_rePassword,
                      hintStyle: Theme.of(context).textTheme.bodyLarge,
                      prefixIcon: Icon(Icons.lock,color:AppColors.lightGreyColor ,),
                      suffixIcon: Icon(Icons.visibility_off_outlined,color:AppColors.lightGreyColor ,),
                    ),
                    SizedBox(height: height*0.02,),
                    CustomElevatedButton(
                        onPressed: register,
                        verticalPadding: height*0.01,
                        backgroundColor: Theme.of(context).cardColor,
                        child: Text(AppLocalizations.of(context)!.sign_up,
                          style: AppStyles.medium20White,)
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${AppLocalizations.of(context)!.already_have_account} ?',
                          style: Theme.of(context).textTheme.bodySmall,),
                        TextButton(onPressed: (){
                          Navigator.pop(context);
                        }, child: Text(AppLocalizations.of(context)!.login,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              decoration: TextDecoration.underline,
                              decorationThickness: 2,
                              decorationColor: Theme.of(context).cardColor
                          ) ,))
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            thickness: 2,
                            color: Theme.of(context).dividerColor,
                            indent: width*0.01,
                            endIndent: width*0.04,
                          ),
                        ),
                        Text(AppLocalizations.of(context)!.or,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        Expanded(
                          child: Divider(
                            thickness: 2,
                            color: Theme.of(context).dividerColor,
                            indent: width*0.04,
                            endIndent: width*0.01,
                          ),
                        ),
                      ],
                    ),
                    CustomElevatedButton(
                        onPressed: signUpWithGoogle,
                        verticalPadding: height*0.02,
                        borderColor: Theme.of(context).dividerColor,
                        backgroundColor: themeProvider.isDark?AppColors.darkInputColor:AppColors.whiteColor,
                        child: Row(
                          spacing: width*0.04,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppAssets.googleLogo),
                            Text(AppLocalizations.of(context)!.sign_up_with_google,
                              style: Theme.of(context).textTheme.labelSmall,),
                          ],
                        )
                    ),
                  ],
                ),
              ),
            ),
          )),
    );
  }

  void register()async{
    if(formKey.currentState?.validate()== true){
      try {
        DialogUtils.showLoading(context: context, loadingText: 'Waiting...');

        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );

        MyUser myUser = MyUser(
            id: credential.user?.uid??'',
            name: nameController.text,
            email: emailController.text
        );
        await FirebaseUtils.addUserInFireStore(myUser);


        var userProvider = Provider.of<UserProvider>(context,listen: false);
        userProvider.updateUser(myUser);

        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(context: context,
            message: 'Register Successfully.',
            title: 'Success' , posActionName: 'Ok',
            posAction: (){
              Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
            });
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context,
            message: 'The password provided is too weak.',
            title: 'Error' , posActionName: 'Ok',
          );
        } else if (e.code == 'email-already-in-use') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context,
            message: 'The account already exists for that email.',
            title: 'Error' , posActionName: 'Ok',
          );
        }
      } catch (e) {
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(context: context,
          message: e.toString(),
          title: 'Error' , posActionName: 'Ok',
        );
      }
    }
  }

  void signUpWithGoogle() async {
    try {
      DialogUtils.showLoading(context: context, loadingText: 'Waiting...');

      var user = await GoogleAuthUtils.signInWithGoogle();

      if (!mounted) return;
      DialogUtils.hideLoading(context: context);


      if (user == null) return;

      Provider.of<UserProvider>(context, listen: false).updateUser(user);

      DialogUtils.showMessage(
        context: context,
        message: 'Register Successfully.',
        title: 'Success',
        posActionName: 'Ok',
        posAction: () {
          Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
        },
      );
    } catch (e) {
      if (!mounted) return;
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'Ok',
      );
    }
  }
}