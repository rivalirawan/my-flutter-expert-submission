import 'dart:io';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

class SslPinningClient {
  static Future<http.Client> get createSSLPinningClient async {
    final SecurityContext context = SecurityContext(withTrustedRoots: false);
    try {
      final List<int> bytes =
          (await rootBundle.load('assets/certificates/certificates.pem'))
              .buffer
              .asUint8List();
      context.setTrustedCertificatesBytes(bytes);
    } catch (e) {
      rethrow;
    }

    final HttpClient httpClient = HttpClient(context: context);
    httpClient.badCertificateCallback =
        (X509Certificate cert, String host, int port) => false;

    return IOClient(httpClient);
  }
}
