import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:core/core.dart';
import 'package:theme/index.dart';
import 'package:widget/index.dart';

part 'auth_mixin/login_mixin.dart';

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
        actions: [
          SvgPicture.asset(
            'assets/svg/logo.svg',
            width: 30,
            height: 30,
          ).horizontalDefaultPadding,
        ],
      ),
      //
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          //
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                spacing: AppConstants.largePadding,
                children: [
                  const SizedBox(
                    height: AppConstants.largePadding * 5,
                  ),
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
                          ref.read(_isPasswordVisible.notifier).state = value ?? false;
                        },
                      ),
                    ],
                  ),
                  //
                  MyButton(
                    onPressed: _login,
                    enabled: !ref.watch(_isLoading),
                    height: AppConstants.formButtonHeight,
                    child: ref.watch(_isLoading)
                        ? const CircularProgressIndicator()
                        : const SubHeadingText(
                            text: LoginStrings.login,
                          ),
                  ),
                  //
                  MyOutlinedButton(
                    text: LoginStrings.signUp,
                    onPressed: () => context.push(
                      Routes.register.path,
                    ),
                    height: AppConstants.formButtonHeight,
                  ),
                  //
                  const SizedBox(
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
            ),
          ),
        ),
      ),
    );
  }
}
