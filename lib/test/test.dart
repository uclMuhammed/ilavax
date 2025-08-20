import 'package:core/core.dart';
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
              // YENİ VE İYİLEŞTİRİLMİŞ KULLANIM:
              // Artık `toColor()` doğrudan bir Color nesnesi döndürüyor.
              final colorFromHash = "#FF5733".toColor();
              DevLog.info(colorFromHash.toString(), 'Color from #RRGGBB');

              // İstediğin formatı da ("0x...") artık doğrudan çevirebilirsin:
              final colorFromIntString = "0xFFFF5733".toColor();
              DevLog.info(colorFromIntString.toString(), 'Color from 0xAARRGGBB');

              DevLog.info('İki renk aynı mı: ${colorFromHash == colorFromIntString}', '');
            },
            child: const Text('test'),
          ),
        ],
      ),
    );
  }
}
