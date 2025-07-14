part of '../forgot_pass.dart';

mixin ForgotPassMixin on ConsumerState<ForgotPass> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _time = StateProvider((ref) => 60);
  final _isLoading = StateProvider((ref) => false);
  Timer? _timer;

  BuildContext? progressProvider;

  BuildContext get progressProviderContext => progressProvider!;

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

  void listenForgotPasswordState() {
    ref.listen(authRepoProvider, (p, n) {
      n.whenOrNull(
        reset: (isLoading, error, user, success) {
          if (isLoading == true) {
            ref.read(_isLoading.notifier).state = true;
          } else if (isLoading == false) {
            ref.read(_isLoading.notifier).state = false;
          } else if (success == true) {
            _startTimer();
            showISnackBar(
              context,
              message: 'Şifre yenileme başarılı',
              type: AlertType.success,
            );
          } else if (error != null) {
            showISnackBar(
              context,
              message: handleAuthException(error).message.toString(),
              type: AlertType.error,
            );
            debugPrint(error.message);
          }
        },
      );
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    progressProvider = null;
    _timer?.cancel();
    super.dispose();
  }

  void _resetPassword() async {
    if (_formKey.currentState!.validate()) {
      ref.read(authRepoProvider.notifier).resetPassword(
            email: _emailController.text,
          );
    }
  }
}
