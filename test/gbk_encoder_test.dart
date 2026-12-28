import 'dart:convert';

import 'package:enough_convert/gbk.dart';
import 'package:test/test.dart';

void main() {
  test('a character outside the BMP is replaced by one GBK character', () {
    expect(gbk.encode('a😀b'), [0x61, 0xA7, 0xF6, 0x62]);
  });

  test('start and end are honoured', () {
    expect(gbk.encoder.convert('abcdef', 2, 4), 'cd'.codeUnits);
  });

  test('chunked encoding handles long strings', () async {
    final text = '中' * 2000;
    final bytes = await Stream.value(
      text,
    ).transform(gbk.encoder).expand((b) => b).toList();
    expect(bytes, gbk.encode(text));
  });

  test('a last slice is encoded and the sink is closed once', () {
    final results = <List<int>>[];
    gbk.encoder
        .startChunkedConversion(ByteConversionSink.withCallback(results.add))
        .addSlice('abcdef', 2, 4, true);
    expect(results, ['cd'.codeUnits]);
  });
}
