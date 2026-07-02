// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.BufferAllocation {
  var resource: other;
  var cpuAddress: hl.Bytes;
  var offset: Int;
  var byteSize: Int;

  static function __constructor__(_: other) {
    this.byteSize = 0;
    this.offset = 0;
    this.cpuAddress = null;
    this.resource = null;
  }
}

