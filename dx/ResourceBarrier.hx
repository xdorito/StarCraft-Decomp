// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.ResourceBarrier {
  var type: Int;
  var flags: Int;
  var resource: other;
  var subResource: Int;
  var stateBefore: Int;
  var stateAfter: Int;

  static function __constructor__(_: other) {
    this.type = 0;
  }
}

