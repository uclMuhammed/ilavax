import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/core/error/auth/firebase_auth_error.dart';
import 'package:ilavax/core/theme/alert_system.dart';
import 'package:ilavax/core/utils/constants.dart';
import 'package:ilavax/widgets/my_buttons.dart';
import 'package:ilavax/widgets/my_form_fields.dart';
import 'package:ilavax/widgets/my_text.dart';

import '../../core/controller/auth/login_c.dart';
import '../../core/enums/route_enmu.dart';

part '../../view_model/auth/login_mixin.dart';

class Login extends ConsumerStatefulWidget {
  const Login({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> with LoginMixin {
  @override
  Widget build(BuildContext context) {
    listenLoginState();
    return Scaffold(
      //
      appBar: AppBar(
        title: const HeadingText(text: LoginStrings.loginTitle),
      ),
      //
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(
            AppConstants.defaultPadding,
          ),
          //
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //
                  SizedBox(
                    height: AppConstants.largePadding * 3,
                  ),
                  //
                  SvgPicture.asset(
                    'assets/svg/logo.svg',
                    width: 75,
                    height: 75,
                  ),
                  //
                  SizedBox(
                    height: AppConstants.largePadding * 2,
                  ),
                  //
                  Column(
                    spacing: AppConstants.defaultPadding,
                    children: [
                      //
                      MyTextFomField(
                        controller: _emailController,
                        labelText: LoginStrings.email,
                        hintText: LoginStrings.emailHint,
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) => value!.emailValidator(),
                      ),
                      //
                      MyTextFomField(
                        controller: _passwordController,
                        labelText: LoginStrings.password,
                        hintText: LoginStrings.passwordHint,
                        prefixIcon: Icons.lock_outline,
                        isObscureText: !ref.watch(_isPasswordVisible),
                        onFieldSubmitted: (value) => _login(),
                        validator: (value) => value!.passwordValidator(),
                      ),
                      //
                      Row(
                        children: [
                          CheckboxWithText(
                            text: LoginStrings.showPassword,
                            value: ref.watch(_isPasswordVisible),
                            onChanged: (value) {
                              ref.read(_isPasswordVisible.notifier).state =
                                  value ?? false;
                            },
                          ),
                        ],
                      ),
                      //
                      MyButton(
                        onPressed: _login,
                        height: AppConstants.formButtonHeight,
                        child: SubHeadingText(
                          text: LoginStrings.login,
                        ),
                      ),
                      //
                      MyOutlinedButton(
                        text: LoginStrings.signUp,
                        onPressed: () => context.pushReplacement(
                          Routes.register.path,
                        ),
                        height: AppConstants.formButtonHeight,
                      ),
                      //
                      SizedBox(
                        height: AppConstants.largePadding * 2,
                      ),
                      //
                      MyTextButton(
                        buttonText: LoginStrings.forgotPassword,
                        onPressed: () => context.push(
                          Routes.forgotPassword.path,
                        ),
                      ),
                      //
                    ],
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
