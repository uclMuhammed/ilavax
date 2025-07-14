part of '../register.dart';

mixin RegisterMixin on ConsumerState<Register> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _passwordController = TextEditingController(text: '12345678');
  final _confirmPasswordController = TextEditingController(text: '12345678');
  final _nameController = TextEditingController(text: 'test');
  final _isPasswordVisible = StateProvider((ref) => false);
  final _isLoading = StateProvider((ref) => false);

  BuildContext? progressProvider;

  BuildContext get progressProviderContext => progressProvider!;

  void listenRegisterState() {
    ref.listen(
      authRepoProvider,
      (p, n) {
        if (!mounted) return;
        n.whenOrNull(
          signUp: (isLoading, error, user, success) {
            if (isLoading) {
              ref.read(_isLoading.notifier).state = true;
            } else if (!isLoading) {
              ref.read(_isLoading.notifier).state = false;
            }
            if (error != null) {
              ref.read(_isLoading.notifier).state = false;
            }
            if (user != null) {
              showISnackBar(
                context,
                message: 'Hoşgeldiniz, ${user.displayName}',
                type: AlertType.success,
              );
            }
            if (error != null) {
              showISnackBar(
                context,
                message: handleAuthException(error).message.toString(),
                type: AlertType.error,
              );
            }
          },
        );
      },
    );
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      ref.read(authRepoProvider.notifier).signUp(
            name: _nameController.text,
            email: _emailController.text,
            password: _passwordController.text,
          );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    _formKey.currentState?.dispose();
    progressProvider = null;
    super.dispose();
  }
}
