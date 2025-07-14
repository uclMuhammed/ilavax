part of '../login.dart';

mixin LoginMixin on ConsumerState<Login> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _passwordController = TextEditingController(text: '12345678');
  final _isPasswordVisible = StateProvider((ref) => false);
  final _isLoading = StateProvider((ref) => false);

  void listenLoginState() {
    ref.listen(
      authRepoProvider,
      (p, n) {
        n.whenOrNull(
          signIn: (isLoading, error, user, success) {
            if (isLoading) {
              ref.read(_isLoading.notifier).state = true;
            } else if (!isLoading) {
              ref.read(_isLoading.notifier).state = false;
            } else if (error != null) {
              ref.read(_isLoading.notifier).state = false;
            } else if (user != null) {
              showISnackBar(
                context,
                message: 'Hoşgeldiniz, ${user.displayName}',
                type: AlertType.success,
              );
            } else if (error == null) {
              showISnackBar(
                context,
                message: handleAuthException(error!).message.toString(),
                type: AlertType.error,
              );
            }
          },
        );
      },
    );
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      ref.read(authRepoProvider.notifier).login(
            email: _emailController.text,
            password: _passwordController.text,
          );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }
}
