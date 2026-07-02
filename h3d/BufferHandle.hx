// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$BufferHandle extends hl.Class {

  dynamic function __constructor__(handle: h3d.Buffer, _: Int) {
    this.buffer = b;
    this.handle = handle;
  }
}

class h3d.BufferHandle {
  var buffer: h3d.Buffer;
  var handle: Int;

  static function __constructor__(b: h3d.BufferHandle, handle: h3d.Buffer, _: Int) {
    this.buffer = b;
    this.handle = handle;
  }
}

