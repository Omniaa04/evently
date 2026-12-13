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
import '../../../../providers/app_theme_provider.dart';
import '../../../../providers/user_provider.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../widgets/custom_text_field.dart';



class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}



class _LoginScreenState extends State<LoginScreen> {


  var emailController = TextEditingController();

  var passwordController = TextEditingController();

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
                    Text(AppLocalizations.of(context)!.login_to_your_account,
                      style: Theme.of(context).textTheme.headlineSmall,),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: (){
                        }, child: Text('${AppLocalizations.of(context)!.forget_password} ?',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              decoration: TextDecoration.underline,
                              decorationThickness: 2,
                              decorationColor: Theme.of(context).cardColor
                          ) ,)),
                      ],
                    ),
                    CustomElevatedButton(
                        onPressed: login,
                        verticalPadding: height*0.01,
                        backgroundColor: Theme.of(context).cardColor,
                        child: Text(AppLocalizations.of(context)!.login,
                          style: AppStyles.medium20White,)
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(AppLocalizations.of(context)!.do_not_have_an_account,
                          style: Theme.of(context).textTheme.bodySmall,),
                        TextButton(onPressed: (){
                          Navigator.of(context).pushNamed(AppRoutes.registerRouteName);

                        }, child: Text(AppLocalizations.of(context)!.sign_up,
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
                        onPressed: loginWithGoogle,
                        verticalPadding: height*0.02,
                        borderColor: Theme.of(context).dividerColor,
                        backgroundColor: themeProvider.isDark?AppColors.darkInputColor:AppColors.whiteColor,
                        child: Row(
                          spacing: width*0.04,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppAssets.googleLogo),
                            Text(AppLocalizations.of(context)!.login_with_google,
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

  void login()async{
    if(formKey.currentState?.validate() == true){
      try {
        DialogUtils.showLoading(context: context,
            loadingText: 'Loading...');

        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );

        var user = await FirebaseUtils.readUserFromFireStore(credential.user?.uid??'');
        if(user == null){
          return ;
        }
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(user);

        DialogUtils.hideLoading(context: context);

        DialogUtils.showMessage(context: context,
            message: 'Login Successfully.',
            title: 'Success' , posActionName: 'Ok',
            posAction: (){
              Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
            });
      }
      on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context,
            message: 'The supplied auth credential is incorrect ,malformed or has expired.',
            title: 'Error' , posActionName: 'Ok',
          );
        }
      }
      catch(e){

        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(context: context,
          message: e.toString(),
          title: 'Error' , posActionName: 'Ok',
        );
      }
    }
  }

  void loginWithGoogle() async {
    try {
      DialogUtils.showLoading(context: context, loadingText: 'Loading...');

      var user = await GoogleAuthUtils.signInWithGoogle();
      print('GOOGLE USER = $user');

      if (!mounted) return;
      DialogUtils.hideLoading(context: context);

      if (user == null) {

        DialogUtils.showMessage(
          context: context,
          message: 'Google sign-in failed or was cancelled. Check the Run console.',
          title: 'Error',
          posActionName: 'Ok',
        );
        return;
      }

      Provider.of<UserProvider>(context, listen: false).updateUser(user);

      DialogUtils.showMessage(
        context: context,
        message: 'Login Successfully.',
        title: 'Success',
        posActionName: 'Ok',
        posAction: () {
          Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
        },
      );
    } catch (e) {
      print('GOOGLE ERROR = $e');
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