part of '../../views/auth/forgot_pass.dart';

mixin ForgotPassMixin on ConsumerState<ForgotPass> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _time = StateProvider((ref) => 60);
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

  void listenForgotPassState() {
    ref.listen(
      forgotPassCProvider,
      (p, n) {
        if (!mounted) return;
        n.when(
          initial: () {},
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
              message: 'Şifre sıfırlama linki email adresinize gönderildi.',
              type: AlertType.success,
            );
            progressProviderContext.pop();
          },
          error: (e) {
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen hata',
              type: AlertType.error,
            );
            progressProviderContext.pop();
          },
        );
      },
    );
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
      await ref.read(forgotPassCProvider.notifier).forgotPass(
            email: _emailController.text,
          );
    }
  }
}
