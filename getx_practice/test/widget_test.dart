import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:getx_practice/controllers/auth_controller.dart';
import 'package:getx_practice/main.dart';
import 'package:getx_practice/models/article.dart';
import 'package:getx_practice/models/cart_item.dart';
import 'package:getx_practice/models/ticket.dart';
import 'package:getx_practice/responses/attraction_response.dart';
import 'package:getx_practice/services/config_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final folder = Directory.systemTemp.createTempSync('massar_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => folder.path,
    );
    await GetStorage.init();
    Get.put(ConfigService());
    await ConfigService.instance.updateServerUrl('http://10.1.1.5:8000/');
  });

  test('Pictures use the server address from the settings', () {
    final attraction = AttractionResponse.fromJson({
      'karnak': {'id': 1, 'title': 'Karnak', 'image': '/storage/karnak.jpg'},
    }).attractions.first;
    expect(attraction.image, 'http://10.1.1.5:8000/storage/karnak.jpg');

    final article = Article.fromJson(
        {'id': 1, 'ArticleHeading': 'A', 'ArticleBody': 'B', 'Img': 'a.jpg'});
    expect(article.image, 'http://10.1.1.5:8000/storage/a.jpg');

    final cartItem = CartItem.fromJson({'id': 1, 'image': '/storage/c.jpg'});
    expect(cartItem.attractionImage, 'http://10.1.1.5:8000/storage/c.jpg');

    final ticket = Ticket.fromJson({'id': 1, 'image': '/storage/t.jpg'});
    expect(ticket.image, 'http://10.1.1.5:8000/storage/t.jpg');
  });

  test('Full and missing addresses are kept', () {
    expect(ConfigService.fullUrl('https://a.com/b.jpg'), 'https://a.com/b.jpg');
    expect(ConfigService.fullUrl(null), null);
    expect(ConfigService.fullUrl(''), null);
  });

  testWidgets('The app opens on the login page', (tester) async {
    Get.put(AuthController());
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Massar App'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });
}
