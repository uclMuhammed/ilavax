part of 'profile.dart';

enum PhotoChoice {
  gallery,
  camera,
}

mixin ProfileMixin on ConsumerState<Profile> {
  // Form Key
  final _nameKey = GlobalKey<FormState>();

  //----------------------------------------------------------------------------
  // User Provider
  final userProvider = StateProvider<User?>(
    (ref) => ref.read(firebaseAuthProvider).currentUser,
  );
  //----------------------------------------------------------------------------

  // Name Provider
  final _name =
      StateProvider<TextEditingController>((ref) => TextEditingController());

  TextEditingController get name => ref.read(_name);

  final profileNameProvider = StateProvider<String?>((ref) => null);

  String? get displayName => ref.watch(profileNameProvider);

  String? get checkDisplayName =>
      ref.watch(firebaseAuthProvider).currentUser!.displayName;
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

  // Is Loading Provider
  final _isProfileLoading = StateProvider((ref) => false);
  final _isEmailVerifyLoading = StateProvider((ref) => false);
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

  // Change Name State

  //----------------------------------------------------------------------------

  // Email Verify State
  void listenEmailVerifyState() {
    ref.listen(
      authRepoProvider,
      (p, n) {
        n.whenOrNull(
          verify: (isLoading, error, user, isSuccess) {
            if (!mounted) return;
            if (isLoading == true) {
              ref.read(_isEmailVerifyLoading.notifier).state = true;
            }
            if (isSuccess) {
              ref.read(_isEmailVerifyLoading.notifier).state = false;
              _startTimer();
              showISnackBar(
                context,
                message: 'Email Doğrulama Başarılı',
                type: AlertType.success,
              );
            } else if (error != null) {
              ref.read(_isEmailVerifyLoading.notifier).state = false;
              _startTimer();
              showISnackBar(
                context,
                message:
                    handleAuthException(error).message ?? 'Bir hata oluştu',
                type: AlertType.error,
              );
            }
          },
        );
      },
    );
  }

  //----------------------------------------------------------------------------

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
            ref.read(_isProfileLoading.notifier).state = true;
          },
          success: () {
            ref.read(_isProfileLoading.notifier).state = false;
            showISnackBar(
              context,
              message: 'Profil Resmi Oluşturuldu',
              type: AlertType.success,
            );
            ref.read(_image.notifier).state = null;
          },
          error: (e) {
            ref.read(_isProfileLoading.notifier).state = false;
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
    try {
      switch (choice) {
        case PhotoChoice.gallery:
          image = await picker.pickImage(
            source: ImageSource.gallery,
            imageQuality: 70, // Resim kalitesini optimize ediyoruz
          );
          break;
        case PhotoChoice.camera:
          image = await picker.pickImage(
            source: ImageSource.camera,
            imageQuality: 70,
          );
          break;
        case null:
          showISnackBar(
            context,
            message: 'Fotoğraf Seçimi Yapınız',
            type: AlertType.error,
          );
          return;
      }

      if (image != null) {
        // Dosya yolunu düzgün şekilde oluşturuyoruz
        final File imageFile = File(image.path);
        if (await imageFile.exists()) {
          ref.read(_image.notifier).state = imageFile;
          await _createProfileImage();
        } else {
          throw Exception('Seçilen dosya bulunamadı');
        }
      }
    } catch (e) {
      showISnackBar(
        context,
        message: 'Resim seçilirken bir hata oluştu: ${e.toString()}',
        type: AlertType.error,
      );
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

    await FirebaseFirestore.instance.collection('users').doc(user!.uid).update({
      'photoURL': photoUrl,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
  //----------------------------------------------------------------------------

  // Send Password Reset Email
  Future<void> _sendPasswordResetEmail() async {
    if (!mounted) return;
  }
  //----------------------------------------------------------------------------

  // Change Name Button
  void _changeNameButton() {
    if (_nameKey.currentState!.validate()) {
      ref
          .read(firebaseFirestoreProvider)
          .collection('users')
          .doc(ref.watch(userProvider)!.uid)
          .update({
        'displayName': name.text.trim(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      context.pop();
      name.clear();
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
