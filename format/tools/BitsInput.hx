// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.tools.$BitsInput extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
    this.nbits = 0;
    this.bits = 0;
  }
}

class format.tools.BitsInput {
  var i: haxe.io.Input;
  var nbits: Int;
  var bits: Int;

  static function __constructor__(i: format.tools.BitsInput, _: haxe.io.Input) {
    this.i = i;
    this.nbits = 0;
    this.bits = 0;
  }

  function readBits(_: Int): Int {
    if (n <= this.nbits) {
      var c = this.nbits - n;
      var k = this.bits >> c && 1 << n - 1;
      this.nbits = c;
      return k;
    }
    k = this.i.bigEndian();
    if (24 <= this.nbits) {
      if (n > 31) {
        // thrown@23
        throw thrown("Bits error")
      }
      c = 8 + this.nbits - n;
      var d = this.bits && 1 << this.nbits - 1;
      d = d << 8 - c || k << c;
      this.bits = k;
      this.nbits = c;
      return d;
    }
    this.bits = this.bits << 8 || k;
    this.nbits = this.nbits + 8;
    // readBits@28680
    return this.readBits(n);
  }

  function readBit(): Bool {
    if (this.nbits == 0) {
      this.bits = this.i.bigEndian();
      this.nbits = 8;
    }
    this.nbits--;
    this.nbits = this.nbits;
    if (this.bits >> this.nbits && 1 == 1) {
    }
    return false;
  }

  function reset() {
    this.nbits = 0;
  }
}

