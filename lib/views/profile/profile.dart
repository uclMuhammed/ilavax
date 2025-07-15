import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:core/index.dart';
import 'package:theme/alert_system.dart';
import 'package:theme/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:widget/index.dart';

part 'profile_mixin.dart';

class Profile extends ConsumerStatefulWidget {
  const Profile({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<Profile> with ProfileMixin {
  @override
  Widget build(BuildContext context) {
    listenProfileImageState();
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
                titlePadding: const EdgeInsets.all(AppConstants.defaultPadding),
                background: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    _buildProfilePhoto(),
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
                    if (ref.watch(firebaseAuthProvider).currentUser!.emailVerified == false) ...[
                      Container(
                        padding: const EdgeInsets.all(AppConstants.defaultPadding),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withAlpha(30),
                          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                        ),
                        child: Row(
                          spacing: AppConstants.defaultPadding / 2,
                          children: [
                            const Icon(
                              Icons.warning,
                              color: AppColors.warning,
                            ),
                            const Flexible(
                              child: BodyText(text: 'Emailiniz Doğrulanmamış.'),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.info_outline),
                            ),
                          ],
                        ),
                      ),
                      MyButton(
                        height: AppConstants.formButtonHeight,
                        enabled: !ref.watch(_isEmailVerifyLoading),
                        onPressed: () {
                          ref.read(authRepoProvider.notifier).verifyEmail();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: AppConstants.defaultPadding / 2,
                          children: [
                            const BodyText(text: 'Email Doğrula'),
                            const Icon(Icons.send),
                            //
                            if (ref.watch(_time) != 60) BodyText(text: '(${ref.watch(_time)})'),
                          ],
                        ),
                      ),
                    ],
                    StreamBuilder(
                      stream: ref
                          .read(firebaseFirestoreProvider)
                          .collection('users')
                          .doc(ref.watch(userProvider)!.uid)
                          .snapshots(),
                      builder: (context, snapshot) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            BodyText(text: snapshot.data?.data()?['displayName'] ?? 'İsimsiz Kullanıcı'),
                            BodyText(text: snapshot.data?.data()?['email'] ?? ''),
                          ],
                        );
                      },
                    ),
                    const Divider(),
                    if (ref.watch(firebaseAuthProvider).currentUser!.emailVerified == true) ...[
                      Row(
                        children: [
                          const SubHeadingText(text: 'Dostlarım'),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.person_add),
                          ),
                        ],
                      ),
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
      itemBuilder: (context) => [
        PopupMenuItem(
          child: const BodyText(text: '🖊 Düzenle'),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppConstants.defaultPadding,
                  children: [
                    Row(
                      children: [
                        const SubHeadingText(text: 'İsim Değiştir'),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertSystem(
                                title: 'Bilgilendirme.',
                                message: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    BodyText(
                                      text: '- İsimde sadece harfle kullanılabilir.',
                                    ),
                                    BodyText(
                                      text: '- İsim en az 3 karakter olmalıdır.',
                                    ),
                                    BodyText(
                                      text: '- İsim en fazla 20 karakter olmalıdır.',
                                    ),
                                    BodyText(
                                      text: '- İsimde özel karakter kullanılabilir.',
                                    ),
                                    SizedBox(
                                      height: AppConstants.defaultPadding,
                                    ),
                                    BodyText(
                                      text:
                                          '- Şifre değiştirmek için butona tıkladığınızda size bir mail gönderilecektir.',
                                    ),
                                  ],
                                ),
                                type: AlertType.info,
                                onConfirm: () {
                                  context.pop();
                                },
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.info_outline,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                    Form(
                      key: _nameKey,
                      child: MyTextFomField(
                        controller: name,
                        labelText: 'İsim',
                        hintText: 'İsim',
                        prefixIcon: Icons.person,
                        suffixIcon: IconButton(
                          onPressed: _changeNameButton,
                          icon: Icon(Icons.save, color: Theme.of(context).colorScheme.tertiary),
                        ),
                        validator: (value) => value!.nameValidator(),
                      ),
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    const Row(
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
            );
          },
        ),
        PopupMenuItem(
          child: const BodyText(text: '👋 Çıkış Yap'),
          onTap: () => ref.read(authRepoProvider.notifier).signOut(),
        ),
      ],
    );
  }

  IconButton themeModeButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        showMenu(
          context: context,
          position: const RelativeRect.fromLTRB(1000, 0, 0, 0),
          items: [
            PopupMenuItem(
              child: const BodyText(text: '☀ Açık Tema'),
              onTap: () {
                ref.read(themeProvider.notifier)
                  ..setThemeMode(ThemeMode.light)
                  ..toggleTheme()
                  ..toggleTheme();
              },
            ),
            PopupMenuItem(
              child: const BodyText(text: '🌘 Koyu Tema'),
              onTap: () {
                ref.read(themeProvider.notifier)
                  ..setThemeMode(ThemeMode.dark)
                  ..toggleTheme()
                  ..toggleTheme();
              },
            ),
            PopupMenuItem(
              child: const BodyText(text: '📱 Sistem Teması'),
              onTap: () {
                ref.read(themeProvider.notifier)
                  ..setThemeMode(ThemeMode.system)
                  ..toggleTheme()
                  ..toggleTheme();
              },
            ),
          ],
        );
      },
      icon: const Icon(
        Icons.palette,
      ),
    );
  }

  Widget _buildProfilePhoto() {
    return StreamBuilder<DocumentSnapshot>(
      stream: ref.read(firebaseFirestoreProvider).collection('users').doc(ref.watch(userProvider)!.uid).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildDefaultAvatar();
        }

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snapshot.data!.data() as Map<String, dynamic>?;
        final photoURL = data?['photoURL'];

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: Theme.of(context).colorScheme.secondary,
              width: 3,
            ),
          ),
          child: GestureDetector(
            onTap: _showPhotoOptions,
            child: Stack(
              children: [
                //
                if (ref.watch(_isProfileLoading))
                  CircleAvatar(
                    radius: 65,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                else
                  CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.onSurface,
                    radius: 65,
                    backgroundImage: photoURL != null ? NetworkImage(photoURL) : null,
                    child: photoURL == null
                        ? Icon(
                            Icons.person,
                            size: 65,
                            color: Theme.of(context).colorScheme.surface,
                          )
                        : null,
                  ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera,
                      size: 20,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDefaultAvatar() {
    return const CircleAvatar(
      radius: 65,
      child: Icon(Icons.person, size: 65),
    );
  }

  void _showPhotoOptions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const SubHeadingText(text: 'Profil Fotoğrafı'),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildPhotoOption(
              icon: Icons.image,
              label: 'Galeri',
              onTap: () {
                context.pop();
                ref.read(_choice.notifier).state = PhotoChoice.gallery;
                _pickImage();
              },
            ),
            _buildPhotoOption(
              icon: Icons.camera_alt,
              label: 'Kamera',
              onTap: () {
                context.pop();
                ref.read(_choice.notifier).state = PhotoChoice.camera;
                _pickImage();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40),
          const SizedBox(height: 8),
          BodyText(text: label),
        ],
      ),
    );
  }
}
