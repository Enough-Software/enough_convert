import 'dart:convert';

import 'package:enough_convert/gbk.dart';
import 'package:test/test.dart';

void main() {
  final bytes = gbk.encode('中文');

  String decodeSlices(List<List<int>> ranges) {
    final result = StringBuffer();
    // the last addSlice closes the sink.
    // ignore: close_sinks
    final sink = gbk.decoder.startChunkedConversion(
      StringConversionSink.fromStringSink(result),
    );
    for (var i = 0; i < ranges.length; i++) {
      sink.addSlice(bytes, ranges[i][0], ranges[i][1], i == ranges.length - 1);
    }
    return result.toString();
  }

  test('a character split between two slices is decoded', () {
    expect(
      decodeSlices([
        [0, 1],
        [1, 4],
      ]),
      '中文',
    );
  });

  test('an empty slice does not consume a pending byte', () {
    expect(
      decodeSlices([
        [0, 1],
        [1, 1],
        [1, 4],
      ]),
      '中文',
    );
  });

  test('an unfinished character in the last slice throws', () {
    expect(
      () => decodeSlices([
        [0, 3],
      ]),
      throwsFormatException,
    );
  });
}
