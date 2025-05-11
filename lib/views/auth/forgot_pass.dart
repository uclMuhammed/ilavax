import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/core/controller/auth/forgot_pass_c.dart';

import '../../core/error/auth/firebase_auth_error.dart';
import '../../core/theme/alert_system.dart';
import '../../core/utils/constants.dart';
import '../../widgets/my_buttons.dart';
import '../../widgets/my_form_fields.dart';
import '../../widgets/my_text.dart';

part '../../view_model/auth/forgot_pass_mixin.dart';

class ForgotPass extends ConsumerStatefulWidget {
  const ForgotPass({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ForgotPassState();
}

class _ForgotPassState extends ConsumerState<ForgotPass> with ForgotPassMixin {
  @override
  Widget build(BuildContext context) {
    listenForgotPassState();
    return Scaffold(
      appBar: AppBar(
        title: const HeadingText(text: 'Şifre Sıfırlama'),
      ),
      body: Padding(
        padding: EdgeInsets.all(AppConstants.defaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: AppConstants.largePadding,
            children: [
              const Icon(
                Icons.lock_reset_rounded,
                size: 50,
              ),
              SubHeadingText(
                textAlign: TextAlign.center,
                text: 'Şifre sıfırlama bağlantısı için email adresinizi girin.',
              ),
              SizedBox(height: AppConstants.smallPadding),
              MyTextFomField(
                controller: _emailController,
                labelText: 'Email',
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email adresi gerekli';
                  }
                  if (!value.contains('@')) {
                    return 'Geçerli bir email adresi girin';
                  }
                  return null;
                },
              ),
              MyButton(
                onPressed: _resetPassword,
                height: AppConstants.formButtonHeight,
                enabled: ref.watch(_time) == 60,
                child: SubHeadingText(
                    text: 'Bağlantıyı Gönder (${ref.watch(_time)})'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
