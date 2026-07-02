// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.UAVBufferViewDesc extends dx.UnorderedAccessViewDesc {
  var firstElement: other;
  var numElements: Int;
  var structureSizeInBytes: Int;
  var counterOffsetInBytes: other;
  var flags: Int;

  static function __constructor__(_: other) {
    this.viewDimension = 1;
  }
}

