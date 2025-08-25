import 'package:flutter_riverpod/flutter_riverpod.dart';

//for toggling between sign Up and Login Fields
final isLoginProvider = StateProvider((ref) {
  return false;
});

//for obscure password at password fields
final hidePasswordProvider = StateProvider((ref) {
  return true;
});
