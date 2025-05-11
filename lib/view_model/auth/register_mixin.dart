part of '../../views/auth/register.dart';

mixin RegisterMixin on ConsumerState<Register> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed@gmail.com');
  final _passwordController = TextEditingController(text: '12345678');
  final _confirmPasswordController = TextEditingController(text: '12345678');
  final _nameController = TextEditingController(text: 'test');
  final _isPasswordVisible = StateProvider((ref) => false);

  BuildContext? progressProvider;

  BuildContext get progressProviderContext => progressProvider!;

  void listenRegisterState() {
    ref.listen(registerCProvider, (p, n) {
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
          showISnackBar(
            context,
            message: 'Kayıt Başarılı',
            type: AlertType.success,
          );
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
    });
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      ref.read(registerCProvider.notifier).register(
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
