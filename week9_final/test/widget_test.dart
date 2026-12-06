import 'package:flutter_test/flutter_test.dart';
import 'package:week9_final/constants.dart';

void main() {
  test('the fixed demo chat uses the general chat id', () {
    expect(kDefaultChatId, 'general');
  });
}
