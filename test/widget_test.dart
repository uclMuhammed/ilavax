// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ilavax/app.dart';
import 'package:ilavax/views/auth/login.dart';
import 'package:ilavax/views/home/home.dart';

void main() {
  testWidgets('Uygulama başlangıç testi: Kullanıcı giriş yapmamışsa Login ekranı gösterilir',
      (WidgetTester tester) async {
    // Test ortamı için uygulamanızı bir ProviderScope ile sarmalayın.
    // Bu, Riverpod kullanan uygulamanızın testlerde düzgün çalışması için gereklidir.
    await tester.pumpWidget(
      const ProviderScope(
        child: App(),
      ),
    );

    // Uygulama ilk açıldığında ve kullanıcı giriş yapmadığında,
    // go_router yönlendirmesinin bizi Login ekranına götürmesini bekliyoruz.
    // Bu yüzden Login widget'ının ekranda olup olmadığını kontrol edelim.
    expect(find.byType(Login), findsOneWidget);
    expect(find.byType(Home), findsNothing);
  });
}
