import 'dart:convert';

import 'package:enough_convert/enough_convert.dart';
import 'package:test/test.dart';

void main() {
  test('Should decode and encode null bytes', () {
    const codecs = <Encoding>[
      Latin2Codec(),
      Windows1251Codec(),
      Koi8rCodec(),
      CodePage850Codec(),
      CodePage858Codec(),
    ];
    for (final codec in codecs) {
      expect(codec.decode([0x41, 0, 0x42]), 'A\u0000B', reason: codec.name);
      expect(codec.encode('A\u0000B'), [0x41, 0, 0x42], reason: codec.name);
    }
  });
}
