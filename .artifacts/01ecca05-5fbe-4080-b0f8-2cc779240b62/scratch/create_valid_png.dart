import 'dart:io';
import 'dart:typed_data';

// CRC32 implementation for PNG chunks
class CRC32 {
  static final int32Table = _makeTable();

  static List<int> _makeTable() {
    final table = List<int>.filled(256, 0);
    for (int i = 0; i < 256; i++) {
      int c = i;
      for (int k = 0; k < 8; k++) {
        if ((c & 1) != 0) {
          c = 0xedb88320 ^ (c >> 1);
        } else {
          c = c >> 1;
        }
      }
      table[i] = c;
    }
    return table;
  }

  static int compute(List<int> bytes) {
    int crc = 0xffffffff;
    for (int b in bytes) {
      crc = (crc >> 8) ^ int32Table[(crc ^ b) & 0xff];
    }
    return ~crc;
  }
}

void main() {
  const width = 128;
  const height = 128;

  // Build raw pixel data (RGBA: blue color [30, 136, 229, 255])
  final rawData = BytesBuilder();
  
  for (int y = 0; y < height; y++) {
    rawData.addByte(0); // filter type 0
    for (int x = 0; x < width; x++) {
      // Blue color: R=30, G=136, B=229, A=255
      rawData.add([30, 136, 229, 255]);
    }
  }

  final compressed = zlib.encode(rawData.toBytes());

  final png = BytesBuilder();
  // PNG Signature
  png.add([137, 80, 78, 71, 13, 10, 26, 10]);

  // IHDR Chunk
  final ihdrData = BytesBuilder();
  ihdrData.add(_int32Bytes(width));
  ihdrData.add(_int32Bytes(height));
  ihdrData.add([8, 6, 0, 0, 0]); // bit depth 8, color type 6 (RGBA), compression 0, filter 0, interlace 0
  _writeChunk(png, 'IHDR', ihdrData.toBytes());

  // IDAT Chunk
  _writeChunk(png, 'IDAT', compressed);

  // IEND Chunk
  _writeChunk(png, 'IEND', []);

  final file = File('assets/icon/app_icon.png');
  file.writeAsBytesSync(png.toBytes());
  print('Valid 128x128 PNG created successfully!');
}

List<int> _int32Bytes(int value) {
  return [
    (value >> 24) & 0xff,
    (value >> 16) & 0xff,
    (value >> 8) & 0xff,
    value & 0xff,
  ];
}

void _writeChunk(BytesBuilder png, String type, List<int> data) {
  final length = data.length;
  final chunkData = BytesBuilder();
  chunkData.add(type.codeUnits);
  chunkData.add(data);

  png.add(_int32Bytes(length));
  png.add(chunkData.toBytes());
  
  final crc = CRC32.compute(chunkData.toBytes());
  png.add(_int32Bytes(crc));
}
