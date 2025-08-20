import 'package:core/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widget/index.dart';
import 'package:ilavax/views/home/home.dart';

class InviteMember extends ConsumerStatefulWidget {
  final ValueChanged<String> onInvite;
  const InviteMember({super.key, required this.onInvite});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _InviteMemberState();
}

class _InviteMemberState extends ConsumerState<InviteMember> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'uclmuhammed1@gmail.com');
  final _showInfo = StateProvider<bool>((ref) => false);

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onInvite(_emailController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInfoVisible = ref.watch(_showInfo);
    final isLoading = ref.watch(isHomeLoading);

    return Form(
      key: _formKey,
      child: AlertDialog(
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        actionsPadding: EdgeInsets.zero,
        title: Row(
          children: [
            const BodyText(text: 'Davet Et'),
            const Spacer(),
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: VisualDensity.minimumDensity,
                vertical: VisualDensity.minimumDensity,
              ),
              onPressed: () {
                ref.read(_showInfo.notifier).state = !ref.read(_showInfo.notifier).state;
              },
              icon: Icon(Icons.info, color: Theme.of(context).colorScheme.secondary),
            ),
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: VisualDensity.minimumDensity,
                vertical: VisualDensity.minimumDensity,
              ),
              onPressed: () => context.pop(),
              icon: const Icon(Icons.close),
            ),
          ],
        ).smallPadding,
        content: Column(
          spacing: AppConstants.smallPadding,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isInfoVisible)
              const BodyText(
                text: ' 🔵 Arkadaşınızın emailini girerek seçili planlara davet edebilirsiniz.',
              ).bottomSmallPadding,
            MyTextFomField(
              controller: _emailController,
              prefixIcon: Icons.email,
              onFieldSubmitted: (value) => _submit(),
              validator: (value) => value!.emailValidator(),
            ),
          ],
        ).smallPadding,
        actions: [
          MyButton(
            onPressed: _submit,
            enabled: !isLoading,
            child: isLoading ? const CircularProgressIndicator() : const BodyText(text: 'Davet Et'),
          ).smallPadding,
        ],
      ),
    );
  }
}
