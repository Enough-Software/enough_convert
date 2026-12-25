import 'dart:convert';

import 'package:enough_convert/enough_convert.dart';
import 'package:test/test.dart';

void main() {
  void check(Encoding codec, int byte, String character) {
    expect(codec.decode([byte]), character, reason: codec.name);
    expect(codec.encode(character), [byte], reason: codec.name);
  }

  test('iso-8859-8 direction marks', () {
    check(const Latin8Codec(), 0xFD, '\u200E');
    check(const Latin8Codec(), 0xFE, '\u200F');
  });

  test('windows-1255 holam haser for vav', () {
    check(const Windows1255Codec(), 0xCA, '\u05BA');
  });

  test('windows-1256 zero width non-joiner', () {
    check(const Windows1256Codec(), 0x9D, '\u200C');
  });
}
