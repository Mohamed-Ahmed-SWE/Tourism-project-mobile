import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart' hide Response;
import 'package:getx_practice/controllers/qr_scan_controller.dart';
import 'package:getx_practice/services/api.dart';

/// Answers like the server, without a network
class FakeServer implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final answer = {
      'valid': true,
      'guestsAllowed': 2,
      'guestType': 1,
      'message': 'Valid ticket'
    };
    return ResponseBody.fromString(jsonEncode(answer), 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  testWidgets('The result stays open until the staff press OK', (tester) async {
    Api.dio = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = FakeServer();
    final controller = QrScanController();

    await tester.pumpWidget(const GetMaterialApp(home: Text('Staff home')));
    Get.to(() => Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              // same steps as the scan page
              final response = await controller.validateTicket('encryptedData123');
              if (response != null && context.mounted) Navigator.pop(context);
            },
            child: const Text('Scan'),
          ),
        ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Scan'));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text('VALID TICKET'), findsOneWidget);
    expect(find.text('Guests Allowed: 2'), findsOneWidget);

    await tester.tap(find.text('OK'));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Staff home'), findsOneWidget);
    expect(find.text('Scan'), findsNothing);
  });
}
