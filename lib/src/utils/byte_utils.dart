import 'dart:typed_data';

import '../kdbx/kdbx_error.dart';

/// A reader of bytes sequence.
class BytesReader {
  final ByteData _data;
  int _offset = 0;

  /// Constructs a [BytesReader] from the [bytes] list.
  BytesReader(List<int> bytes)
      : _data = Uint8List.fromList(bytes).buffer.asByteData();

  /// Reads an unsigned 64-bit integer.
  int readUint64() {
    final result = _data.getUint64(_offset, Endian.little);
    _offset += Uint64List.bytesPerElement;
    return result;
  }

  /// Reads an signed 64-bit integer.
  int readInt64() {
    final result = _data.getInt64(_offset, Endian.little);
    _offset += Int64List.bytesPerElement;
    return result;
  }

  /// Reads an unsigned 32-bit integer.
  int readUint32() {
    final result = _data.getUint32(_offset, Endian.little);
    _offset += Uint32List.bytesPerElement;
    return result;
  }

  /// Reads an signed 32-bit integer.
  int readInt32() {
    final result = _data.getInt32(_offset, Endian.little);
    _offset += Int32List.bytesPerElement;
    return result;
  }

  /// Reads an unsigned 16-bit integer.
  int readUint16() {
    final result = _data.getUint16(_offset, Endian.little);
    _offset += Uint16List.bytesPerElement;
    return result;
  }

  /// Reads an unsigned 8-bit integer.
  int readUint8() {
    final result = _data.getUint8(_offset);
    _offset += Uint8List.bytesPerElement;
    return result;
  }

  /// Reads bytes sequence with [length].
  Uint8List readBytes(int length) {
    if (length < 0 || _offset + length > _data.lengthInBytes) {
      throw const FileCorruptedError('unexpected end of data');
    }

    final result = _data.buffer.asUint8List(_offset, length);
    _offset += length;
    return result;
  }

  /// Reads remaining amount of bytes.
  Uint8List readBytesToEnd() {
    final result = _data.buffer.asUint8List(_offset);
    _offset = _data.lengthInBytes;
    return result;
  }

  /// The bytes were already read.
  List<int> get past => _data.buffer.asUint8List(0, _offset);

  /// The remaining length of bytes.
  int get bytesLeft => _data.lengthInBytes - _offset;
}

/// A writer to a sequence of bytes.
class BytesWriter {
  final _builder = BytesBuilder();

  /// Writes unsigned 64-bit integer.
  void writeUint64(int value) {
    final data = ByteData(Uint64List.bytesPerElement)
      ..setUint64(0, value, Endian.little);
    _builder.add(data.buffer.asUint8List());
  }

  /// Writes signed 64-bit integer.
  void writeInt64(int value) {
    final data = ByteData(Int64List.bytesPerElement)
      ..setInt64(0, value, Endian.little);
    _builder.add(data.buffer.asUint8List());
  }

  /// Writes unsigned 32-bit integer.
  void writeUint32(int value) {
    final data = ByteData(Uint32List.bytesPerElement)
      ..setUint32(0, value, Endian.little);
    _builder.add(data.buffer.asUint8List());
  }

  /// Writes signed 32-bit integer.
  void writeInt32(int value) {
    final data = ByteData(Int32List.bytesPerElement)
      ..setInt32(0, value, Endian.little);
    _builder.add(data.buffer.asUint8List());
  }

  /// Writes unsigned 16-bit integer.
  void writeUint16(int value) {
    final data = ByteData(Uint16List.bytesPerElement)
      ..setUint16(0, value, Endian.little);
    _builder.add(data.buffer.asUint8List());
  }

  /// Writes unsigned 8-bit integer.
  void writeUint8(int value) => _builder.add([value]);

  /// Writes list of the [bytes].
  void writeBytes(List<int> bytes) => _builder.add(bytes);

  ///The result bytes sequence.
  Uint8List get bytes => _builder.toBytes(); //TODO: return without copy
}
