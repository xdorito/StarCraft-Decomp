// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.Event {
  var kind: other;
  var relX: Float;
  var relY: Float;
  var relZ: Float;
  var propagate: Bool;
  var cancel: Bool;
  var button: Int;
  var touchId: Int;
  var keyCode: Int;
  var charCode: Int;
  var wheelDelta: Float;

  static function __constructor__(k: hxd.Event, x: other, y: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    this.button = 0;
    this.kind = k;
    this.relX = x;
    this.relY = y;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    switch (this.kind.constructorIndex) {
      case 5:
        // ftos@618
        // __alloc__@16
        // __add__@21
      case 8:
        // itos@24
        // __alloc__@16
        // __add__@21
      case 0:
        // itos@24
        // __alloc__@16
        // __add__@21
      case 11:
        // itos@24
        // __alloc__@16
        // __add__@21
      case 2:
    }
    // __add__@21
    return string(this.kind) + "[" + this.relX + "," + this.relY + "]" + "";
  }

  function __string(): hl.Bytes {
    // toString@2997
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxd.$Event extends hl.Class {

  dynamic function __constructor__(x: other, y: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    this.button = 0;
    this.kind = k;
    this.relX = x;
    this.relY = y;
  }
}

