import 'dart:convert';

import 'package:enough_convert/enough_convert.dart';
import 'package:test/test.dart';

void main() {
  const codec = Windows1252Codec(allowInvalid: true);

  test('chunked encoding of a character outside the BMP', () {
    final bytes = <int>[];
    codec.encoder.startChunkedConversion(
        ByteConversionSink.withCallback(bytes.addAll),
      )
      ..add('a😀é')
      ..close();
    expect(bytes, [0x61, 0x3F, 0xE9]);
  });

  test('start and end are string positions', () {
    expect(codec.encoder.convert('😀ab', 2, 3), [0x61]);
    expect(codec.encoder.convert('😀ab', 2), [0x61, 0x62]);
  });
}
