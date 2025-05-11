part of '../../views/home/profile.dart';

enum PhotoChoice {
  gallery,
  camera,
}

mixin ProfileMixin on ConsumerState<Profile> {
  // Form Key
  final _formKey = GlobalKey<FormState>();
  //----------------------------------------------------------------------------
  // User Provider
  final userProvider = StateProvider<User?>(
    (ref) => ref.read(firebaseAuthProvider).currentUser,
  );

  late final User? user = ref.watch(userProvider);
  //----------------------------------------------------------------------------

  // Name Provider
  final _name =
      StateProvider<TextEditingController>((ref) => TextEditingController());

  TextEditingController get name => ref.read(_name);
  //----------------------------------------------------------------------------

  // Timer Provider
  final _time = StateProvider((ref) => 60);

  Timer? _timer;
  //----------------------------------------------------------------------------

  // Image Provider
  final _image = StateProvider<File?>((ref) => null);
  //----------------------------------------------------------------------------

  // Choice Provider
  final _choice = StateProvider<PhotoChoice?>((ref) => null);

  PhotoChoice? get choice => ref.read(_choice);
  //----------------------------------------------------------------------------

  // Progress Provider
  BuildContext? progressProvider;

  BuildContext get progressProviderContext => progressProvider!;
  //----------------------------------------------------------------------------

  // Timer
  Future<void> _startTimer() async {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final currentTime = ref.read(_time);
      if (currentTime > 0) {
        ref.read(_time.notifier).state = currentTime - 1;
      } else {
        timer.cancel();
        ref.read(_time.notifier).state = 60;
      }
    });
  }

  //----------------------------------------------------------------------------
  // User Change Password State
  void listenUserChangePasswordState() {
    ref.listen(
      forgotPassCProvider,
      (p, n) {
        if (!mounted) return;
        n.when(
          initial: () {},
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (c) {
                progressProvider = c;
                return const Center(child: CircularProgressIndicator());
              },
            );
          },
          success: () {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: 'Şifre sıfırlama linki gönderildi',
              type: AlertType.success,
            );
          },
          error: (e) {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen Hata',
              type: AlertType.error,
            );
          },
        );
      },
    );
  }

  // Change Name State
  void listenChangeNameState() {
    ref.listen(
      changeNameCProvider,
      (p, n) {
        if (!mounted) return;
        n.when(
          initial: () {
            name.clear();
          },
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (c) {
                progressProvider = c;
                return const Center(child: CircularProgressIndicator());
              },
            );
          },
          success: () {
            progressProviderContext.pop();
            name.clear();
            ref.read(firebaseAuthProvider).currentUser?.reload();
            showISnackBar(
              context,
              message: 'İsim Değiştirildi',
              type: AlertType.success,
            );
          },
          error: (e) {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen Hata',
              type: AlertType.error,
            );
          },
        );
      },
    );
  }
  //----------------------------------------------------------------------------

  // Email Verify State
  void listenEmailVerifyState() {
    ref.listen(
      sendEmailVerificationCProvider,
      (p, n) {
        if (!mounted) return;
        n.whenOrNull(
          loading: () {
            _startTimer();
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (c) {
                progressProvider = c;
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            );
          },
          success: () {
            showISnackBar(
              context,
              message: 'Emailiniz Doğrulama Linki Gönderildi.',
              type: AlertType.success,
            );
            progressProviderContext.pop();
          },
          error: (e) {
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen Hata',
              type: AlertType.error,
            );
          },
        );
      },
    );
  }
  //----------------------------------------------------------------------------

  // Logout State
  void listenLogoutState() {
    ref.listen(
      logoutCProvider,
      (p, n) {
        if (!mounted) return;
        n.when(
          initial: () {},
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (c) {
                progressProvider = c;
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            );
          },
          success: () {
            progressProvider = null;
            showISnackBar(
              context,
              message: 'Güle Gülee 👋',
              type: AlertType.success,
            );
          },
          error: (e) {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen Hata',
              type: AlertType.error,
            );
          },
        );
      },
    );
  }
  //----------------------------------------------------------------------------

  // Profile Image State
  void listenProfileImageState() {
    ref.listen(
      profileImageCProvider,
      (p, n) {
        if (!mounted) return;
        n.when(
          initial: () {},
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (c) {
                progressProvider = c;
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            );
          },
          success: () {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: 'Profil Resmi Oluşturuldu',
              type: AlertType.success,
            );
            ref.read(_image.notifier).state = null;
          },
          error: (e) {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: e.message.toString(),
              type: AlertType.error,
            );
          },
        );
      },
    );
  }
  //----------------------------------------------------------------------------

  // Pick Image
  Future<void> _pickImage() async {
    if (!mounted) return;
    final ImagePicker picker = ImagePicker();
    final XFile? image;
    switch (choice) {
      case PhotoChoice.gallery:
        image = await picker.pickImage(source: ImageSource.gallery);
        break;
      case PhotoChoice.camera:
        image = await picker.pickImage(source: ImageSource.camera);
        break;
      case null:
        throw Exception('Fotoğraf Seçimi Yapınız');
    }

    if (image != null) {
      ref.read(_image.notifier).state = File(image.path);
      await _createProfileImage();
      return;
    }
  }
  //----------------------------------------------------------------------------

  // Create Profile Image
  Future<void> _createProfileImage() async {
    if (ref.watch(_image) == null) return;

    final storage = ref.read(profileImageCProvider.notifier);

    final user = ref.read(firebaseAuthProvider).currentUser;

    final photoUrl = await storage.uploadProfileImage(
      ref.read(_image)!,
    );

    await user?.updatePhotoURL(photoUrl);

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .collection('profilePhotos')
        .doc(user.uid)
        .set({
      'photoURL': photoUrl,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
  //----------------------------------------------------------------------------

  // Send Password Reset Email
  Future<void> _sendPasswordResetEmail() async {
    if (!mounted) return;
    ref.read(forgotPassCProvider.notifier).forgotPass(
          email: ref.read(firebaseAuthProvider).currentUser!.email!,
        );
  }
  //----------------------------------------------------------------------------

  // Change Name Button
  void _changeNameButton() {
    if (_formKey.currentState!.validate()) {
      ref.read(changeNameCProvider.notifier).changeName(name: name.text);
    }
  }

  //----------------------------------------------------------------------------
  @override
  void dispose() {
    progressProvider = null;
    _timer?.cancel();
    super.dispose();
  }
}
