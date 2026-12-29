## 1.7.4
- Fix 8-bit encoders throwing a `RangeError` on chunked input with characters outside the Basic Multilingual Plane.

- Thanks to [Saiyam Verma](https://github.com/Vermasaiyam) for the fix!

## 1.7.3
- Fix GBK encoding for string slices, large chunks, and characters outside the Basic Multilingual Plane.
- Fix chunked GBK decoding when a two-byte character spans input slices, including slices with nonzero start offsets.
- Fix the Big5 encoder to respect the requested start and end offsets.
- Update the ISO 8859-8 encoding test to use the correct left-to-right and right-to-left marks (`U+200E` and `U+200F`).

- Thanks to [Saiyam Verma](https://github.com/Vermasaiyam) for all four changes.

## 1.7.2
- Fix 8-bit decoders to preserve null bytes (`0x00`) as `U+0000`.
- Correct character mappings in ISO 8859-8, Windows-1255, and Windows-1256.

- Thanks to [Saiyam Verma](https://github.com/Vermasaiyam) for both codec fixes.

## 1.7.1
- Add CP-858 encoding support (CP-850 with the euro sign), thanks to [maurovanetti](https://github.com/maurovanetti).

## 1.7.0
- Add Windows-1255 encoding support and expose base encoders and decoders, thanks to [Jar0T](https://github.com/Jar0T).
- Update dependencies.

## 1.6.0
- Add cp-850 / DOS-Latin-1 encoding support.
- Improve documentation.

## 1.5.0
- Thanks to [bobaxix](https://github.com/bobaxix) both KOI8-R as well as KOI8-U codecs are now supported.
- Add support for [big5](https://en.wikipedia.org/wiki/Big5) encoding by forking https://github.com/douasin/big5-dart.
- Restructure the package to hide implementation details - in doubt `import 'package:enough_convert/enough_convert.dart';`.
- Improve documentation and code style

## 1.4.0
- Thanks to [moheb2000](https://github.com/moheb2000) now the Windows-1256 codec (Persian) works as expected.

## 1.3.0
- Add support the following encoding thanks to [habbas11](https://github.com/habbas11):
  * Windows-1256 / cp-1256

## 1.2.0
- Add support the following encodings:
  * Windows-1253 / cp-1253
  * Windows-1254 / cp-1254


## 1.1.0
- Support chunked conversion

## 1.0.0
- Add null-safety

## 0.10.0

- Decoding data does not change the data anymore, as this is not expected behavior 
- Forked [fast_gbk](https://github.com/lixiangthinker/fast_gbk) into enough_convert to support GBK and GB2312 encodings

## 0.9.0

- Initial version with support for ISO 8859 1-16, Windows 1250, 1251 and 1252 character encodings 
