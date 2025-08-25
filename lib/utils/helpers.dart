import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

//=======For Showing the Toast Message=================
void showtoast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
  );
}

//========For Checking Internet Connectivity============
Future<bool> isInternetConnected() async {
  final result = await Connectivity().checkConnectivity();
  if (result.contains(ConnectivityResult.none)) {
    return false;
  } else {
    return true;
  }
}

Future<Uint8List?> pickImage(WidgetRef ref) async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(source: ImageSource.gallery);
  if (picked != null) {
    final bytes = await picked.readAsBytes();
    return bytes;
  }
  return null;
}
