import 'dart:math' as math;

import 'package:core/devlog/devlog.dart';
import 'package:core/enums/enums.dart';
import 'package:core/repo/plans/plans_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget/widget.dart';

// WİDGET İÇİNDE KULLANIM
class PlanManagementScreen extends ConsumerStatefulWidget {
  const PlanManagementScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PlanManagementScreenState();
}

class _PlanManagementScreenState extends ConsumerState<PlanManagementScreen> {
  void _addOrRemoveMember(String planId, String userId, AddOrRemoveMember action) {
    try {
      ref.read(plansRepoProvider.notifier).managePlanUser(planId, userId, action.value);
      DevLog.success('Kullanıcı $userId plana eklendi', 'PlanManagementScreen');
      showISnackBar(context, message: 'Kullanıcı $userId plana eklendi', type: AlertType.success);
    } catch (e) {
      DevLog.error('Bir hata oluştu', 'PlanManagementScreen', error: e);
      showISnackBar(context, message: 'Bir hata oluştu', type: AlertType.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MyButton(
            onPressed: () {
              _addOrRemoveMember(
                'mPp1h8ZhzTnkFXRXACxr',
                'MFZrTlUD9jUNr5DQ0TI7qjT4kM02',
                AddOrRemoveMember.add,
              );
              var number = 1 * math.pow(2, 60);
              DevLog.info(number.toString(), 'test math');
            },
            child: const Text('test'),
          ),
        ],
      ),
    );
  }
}
