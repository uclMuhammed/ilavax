import 'dart:async';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:theme/index.dart';
import 'package:widget/index.dart';

part 'auth_mixin/forgot_pass_mixin.dart';

class ForgotPass extends ConsumerStatefulWidget {
  const ForgotPass({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ForgotPassState();
}

class _ForgotPassState extends ConsumerState<ForgotPass> with ForgotPassMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const HeadingText(text: 'Şifre Sıfırlama'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          AppConstants.defaultPadding,
        ),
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
              const SubHeadingText(
                textAlign: TextAlign.center,
                text: 'Şifre sıfırlama bağlantısı için email adresinizi girin.',
              ),
              const SizedBox(height: AppConstants.smallPadding),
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
                enabled: ref.watch(_isLoading) ? false : true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SubHeadingText(
                      text: 'Bağlantıyı Gönder ',
                    ),
                    SubHeadingText(
                      text: ref.watch(_time) != 60 ? '(${ref.watch(_time)})' : '',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
