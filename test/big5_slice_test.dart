import 'package:enough_convert/big5.dart';
import 'package:test/test.dart';

void main() {
  test('the encoder honours start and end', () {
    const encoder = Big5Encoder();

    expect(encoder.convert('abcdef', 2, 4), 'cd'.codeUnits);
    expect(encoder.convert('abcdef', 3), 'def'.codeUnits);
    expect(encoder.convert('中文字', 1, 2), encoder.convert('文'));
  });
}
