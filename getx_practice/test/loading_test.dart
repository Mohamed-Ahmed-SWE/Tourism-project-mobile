import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_practice/controllers/base_controller.dart';

class TestController extends GetxController with BaseController {}

void main() {
  testWidgets('Loading closes even when a message is open', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: Scaffold()));
    final controller = TestController();

    controller.showLoading();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    Get.snackbar('Success', 'Item added');
    await tester.pump(const Duration(milliseconds: 500));
    controller.hideLoading();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
