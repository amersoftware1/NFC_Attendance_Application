import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';

class NfcService {
  static Future<bool> getNfcStatus() async {
    if (await FlutterNfcKit.nfcAvailability == NFCAvailability.available) {
      return true;
    } else {
      return false;
    }
  }

  static Future<String> poll() async {
    String uid;
    try {
      NFCTag nfcTag = await FlutterNfcKit.poll();
      uid = nfcTag.id;
    } catch (e) {
      throw Exception("no uid was polled");
    } finally {
      await FlutterNfcKit.finish();
    }

    return uid;
  }
}
