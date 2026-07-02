// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.ArrayBufferViewImpl {
  var bytes: haxe.io.Bytes;
  var byteOffset: Int;
  var byteLength: Int;

  static function __constructor__(bytes: haxe.io.ArrayBufferViewImpl, pos: haxe.io.Bytes, length: Int, _: Int) {
    this.bytes = bytes;
    this.byteOffset = pos;
    this.byteLength = length;
  }
}

