part of '../../views/auth/login.dart';

mixin LoginMixin on ConsumerState<Login> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _passwordController = TextEditingController(text: '12345678');
  final _isPasswordVisible = StateProvider((ref) => false);

  BuildContext? progressProvider;

  BuildContext get progressProviderContext => progressProvider!;

  void listenLoginState() {
    ref.listen(
      loginCProvider,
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
          success: (user) {
            progressProvider = null;
            return user;
          },
          error: (e) {
            progressProviderContext.pop();
            showISnackBar(
              context,
              message: handleAuthException(e).message ?? 'Bilinmeyen hata',
              type: AlertType.error,
            );
          },
        );
      },
    );
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      ref.read(loginCProvider.notifier).login(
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
    progressProvider = null;
    super.dispose();
  }
}
