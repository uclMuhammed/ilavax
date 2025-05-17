import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/core/controller/auth/forgot_pass_c.dart';
import 'package:ilavax/core/controller/auth/logout_c.dart';
import 'package:ilavax/core/controller/auth/send_email_verification_c.dart';
import 'package:ilavax/core/controller/storage/profile_image_c.dart';
import 'package:ilavax/core/error/auth/firebase_auth_error.dart';
import 'package:ilavax/core/providers/firebase_p.dart';
import 'package:ilavax/core/providers/theme_p.dart';
import 'package:ilavax/core/theme/alert_system.dart';
import 'package:ilavax/core/theme/theme.dart';
import 'package:ilavax/widgets/my_buttons.dart';
import 'package:ilavax/widgets/my_form_fields.dart';
import 'package:ilavax/widgets/my_text.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/controller/auth/change_name_c.dart';
import '../../core/utils/constants.dart';

part '../../view_model/home/profile_mixin.dart';

class Profile extends ConsumerStatefulWidget {
  const Profile({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<Profile> with ProfileMixin {
  @override
  void initState() {
    debugPrint(ref.read(firebaseAuthProvider).currentUser?.uid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    listenChangeNameState();
    listenProfileImageState();
    listenEmailVerifyState();
    listenLogoutState();
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              title: const SubHeadingText(
                text: 'PROFİLİM',
              ),
              expandedHeight: 200,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.all(AppConstants.defaultPadding),
                background: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(),
                    Stack(
                      children: [
                        photoChangeButton(context),
                        photoChangeButtonIcon(context),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                themeModeButton(context),
                popupMenu(),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppConstants.defaultPadding,
                  children: [
                    if (user?.emailVerified == false) ...[
                      Container(
                        padding: EdgeInsets.all(AppConstants.defaultPadding),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(
                              AppConstants.defaultBorderRadius),
                        ),
                        child: Row(
                          spacing: AppConstants.defaultPadding / 2,
                          children: [
                            Icon(
                              Icons.warning,
                              color: AppColors.warning,
                            ),
                            Flexible(
                              child: BodyText(text: 'Emailiniz Doğrulanmamış.'),
                            ),
                          ],
                        ),
                      ),
                      MyButton(
                        height: AppConstants.formButtonHeight,
                        enabled: ref.watch(_time) == 60,
                        onPressed: () {
                          ref
                              .read(sendEmailVerificationCProvider.notifier)
                              .sendEmailVerification();
                        },
                        child: BodyText(
                            text: 'Emaili Doğrula (${ref.watch(_time)})'),
                      ),
                    ],
                    BodyText(text: user?.displayName ?? ''),
                    BodyText(text: user?.email ?? ''),
                    const Divider(),
                    if (user?.emailVerified == true) ...[
                      const SubHeadingText(text: ' İLANLARIM'),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PopupMenuButton<dynamic> popupMenu() {
    return PopupMenuButton(
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            child: const BodyText(text: '🖊 Düzenle'),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  content: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppConstants.defaultPadding,
                      children: [
                        Row(
                          children: [
                            SubHeadingText(text: 'İsim Değiştir'),
                          ],
                        ),
                        MyTextFomField(
                          controller: name,
                          labelText: 'İsim',
                          hintText: 'İsim',
                          prefixIcon: Icons.person,
                          suffixIcon: IconButton(
                            onPressed: _changeNameButton,
                            icon: Icon(Icons.save,
                                color: Theme.of(context).colorScheme.primary),
                          ),
                          validator: (value) => value!.nameValidator(),
                        ),
                        Row(
                          children: [
                            SubHeadingText(text: 'Şifre Değiştir'),
                          ],
                        ),
                        MyButton(
                          height: AppConstants.formButtonHeight,
                          width: 200,
                          onPressed: _sendPasswordResetEmail,
                          child: const BodyText(text: 'Şifre Değiştir'),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          PopupMenuItem(
            child: const BodyText(text: '👋 Çıkış Yap'),
            onTap: () => ref.read(firebaseAuthProvider).signOut(),
          ),
        ];
      },
    );
  }

  IconButton themeModeButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        showMenu(
          context: context,
          position: RelativeRect.fromLTRB(1000, 0, 0, 0),
          items: [
            PopupMenuItem(
              child: const BodyText(text: '☀ Açık Tema'),
              onTap: () {
                ref.read(themeProvider.notifier).setThemeMode(ThemeMode.light);
                debugPrint(ref.watch(themeProvider).toString());
              },
            ),
            PopupMenuItem(
              child: const BodyText(text: '🌙 Koyu Tema'),
              onTap: () {
                ref.read(themeProvider.notifier).setThemeMode(ThemeMode.dark);
              },
            ),
            PopupMenuItem(
              child: const BodyText(text: '📱 Sistem Teması'),
              onTap: () {
                ref.read(themeProvider.notifier).setThemeMode(ThemeMode.system);
              },
            ),
          ],
        );
      },
      icon: Icon(
        Icons.palette,
      ),
    );
  }

  //Photo Change Button Icon
  Positioned photoChangeButtonIcon(BuildContext context) {
    return Positioned(
      bottom: 0,
      right: 0,
      child: Icon(
        Icons.camera,
        size: AppConstants.largeIconSize,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
  //----------------------------------------------------------------------------

  //Photo Change Button
  GestureDetector photoChangeButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const SubHeadingText(text: 'Profil Resmi Oluştur'),
            content: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.image),
                    TextButton(
                      onPressed: () {
                        ref.read(_choice.notifier).state = PhotoChoice.gallery;
                        _pickImage();
                        context.pop();
                      },
                      child: const BodyText(text: 'Galeri'),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera),
                    TextButton(
                      onPressed: () {
                        ref.read(_choice.notifier).state = PhotoChoice.camera;
                        _pickImage();
                        context.pop();
                      },
                      child: const BodyText(text: 'Kamera'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      child: StreamBuilder<DocumentSnapshot>(
        stream: ref
            .read(firebaseFirestoreProvider)
            .collection('users')
            .doc(user!.uid)
            .collection('profilePhotos')
            .doc(user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return CircleAvatar(
              radius: 65,
              child: Icon(
                Icons.person,
                size: 65,
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          final data = snapshot.data!.data() as Map<String, dynamic>;
          final photoURL = data['photoURL'];
          debugPrint(photoURL);
          return CircleAvatar(
            radius: 65,
            backgroundImage: photoURL != null ? NetworkImage(photoURL) : null,
            child: photoURL == null
                ? Icon(
                    Icons.person,
                    size: 65,
                  )
                : null,
          );
        },
      ),
    );
  }
  //----------------------------------------------------------------------------
}
