import 'package:flutter_riverpod/flutter_riverpod.dart';

//for obscure password at password fields
final hidePasswordAtRegProvider = StateProvider((ref) {
  return true;
});

//for obscure password at password fields
final hideConfirmPasswordProvider = StateProvider((ref) {
  return true;
});
