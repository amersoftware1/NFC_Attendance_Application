import 'package:flutter/foundation.dart';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';

class NfcService {
  final nfcStatus = ValueNotifier<bool>(false);

  Future<ValueListenable<bool>> getNfcStatus() async {
    if (await FlutterNfcKit.nfcAvailability == NFCAvailability.available) {
      nfcStatus.value = true;
    } else {
      nfcStatus.value = false;
    }
    return nfcStatus;
  }

  Future<String> poll() async {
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
