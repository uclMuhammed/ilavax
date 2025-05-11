import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/controller/auth/register_c.dart';
import '../../core/enums/route_enmu.dart';
import '../../core/error/auth/firebase_auth_error.dart';
import '../../core/theme/alert_system.dart';
import '../../core/utils/constants.dart';
import '../../widgets/my_buttons.dart';
import '../../widgets/my_form_fields.dart';
import '../../widgets/my_text.dart';

part '../../view_model/auth/register_mixin.dart';

class Register extends ConsumerStatefulWidget {
  const Register({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterState();
}

class _RegisterState extends ConsumerState<Register> with RegisterMixin {
  @override
  Widget build(BuildContext context) {
    listenRegisterState();
    return Scaffold(
      //
      appBar: AppBar(
        title: const HeadingText(text: RegisterStrings.registerTitle),
      ),
      //
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppConstants.defaultPadding),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: AppConstants.defaultPadding,
                children: [
                  const SizedBox(height: AppConstants.largePadding),
                  SvgPicture.asset(
                    'assets/svg/logo.svg',
                    width: 75,
                    height: 75,
                  ),
                  const SizedBox(height: AppConstants.largePadding),
                  MyTextFomField(
                    controller: _nameController,
                    labelText: RegisterStrings.name,
                    hintText: RegisterStrings.nameHint,
                    prefixIcon: Icons.person_outline,
                    keyboardType: TextInputType.name,
                    validator: (value) => value!.nameValidator(),
                  ),
                  MyTextFomField(
                    controller: _emailController,
                    labelText: RegisterStrings.email,
                    hintText: RegisterStrings.emailHint,
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => value!.emailValidator(),
                  ),
                  MyTextFomField(
                    controller: _passwordController,
                    labelText: RegisterStrings.password,
                    hintText: RegisterStrings.passwordHint,
                    prefixIcon: Icons.lock_outline,
                    isObscureText: !ref.watch(_isPasswordVisible),
                    keyboardType: TextInputType.visiblePassword,
                    validator: (value) => value!.passwordValidator(),
                  ),
                  MyTextFomField(
                    isObscureText: !ref.watch(_isPasswordVisible),
                    controller: _confirmPasswordController,
                    labelText: RegisterStrings.confirmPassword,
                    hintText: RegisterStrings.confirmPasswordHint,
                    prefixIcon: Icons.lock_outline,
                    keyboardType: TextInputType.visiblePassword,
                    validator: (value) => value!.confirmPasswordValidator(
                      _passwordController.text,
                    ),
                  ),
                  CheckboxWithText(
                    text: RegisterStrings.showPassword,
                    value: ref.watch(_isPasswordVisible),
                    onChanged: (value) {
                      ref.read(_isPasswordVisible.notifier).state =
                          value ?? false;
                    },
                  ),
                  MyButton(
                    onPressed: _register,
                    height: AppConstants.formButtonHeight,
                    child: SubHeadingText(text: RegisterStrings.register),
                  ),
                  SizedBox(height: AppConstants.smallPadding),
                  RichText(
                    text: TextSpan(
                      text: RegisterStrings.alreadyHaveAccount,
                      children: [
                        TextSpan(
                          text: '  ${RegisterStrings.login}',
                          style: TextStyle(
                            fontSize: AppConstants.bodyLargeSize,
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.go(Routes.login.path);
                            },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
