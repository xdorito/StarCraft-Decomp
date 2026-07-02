// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.crypto.$BaseCode extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Bytes) {
    var len = base.length;
    var nbits = 1;
    while (len > 1 << nbits) {
      nbits++;
    }
    if (nbits <= 8) {
    }
    if (len != 1 << nbits) {
      // thrown@23
      throw thrown("BaseCode : base length must be a power of two.")
    }
    this.base = base;
    this.nbits = nbits;
  }
}

class haxe.crypto.BaseCode {
  var base: haxe.io.Bytes;
  var nbits: Int;
  var tbl: hl.types.ArrayBytes_Int;

  static function __constructor__(base: haxe.crypto.BaseCode, _: haxe.io.Bytes) {
    var len = base.length;
    var nbits = 1;
    while (len > 1 << nbits) {
      nbits++;
    }
    if (nbits <= 8) {
    }
    if (len != 1 << nbits) {
      // thrown@23
      throw thrown("BaseCode : base length must be a power of two.")
    }
    this.base = base;
    this.nbits = nbits;
  }

  function encodeBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    var nbits = this.nbits;
    var base = this.base;
    var size = b.length * 8 / nbits;
    if (b.length * 8 % nbits == 0) {
    }
    // alloc@350
    var out = alloc(size + 1);
    var buf = 0;
    var curbits = 0;
    var mask = 1 << nbits - 1;
    var pin = 0;
    var pout = 0;
    while (size > pout) {
      while (nbits > curbits) {
        curbits = curbits + 8;
        buf = buf << 8;
        reg15++;
        // get@351
        buf = buf || b.get(pin);
      }
      curbits = curbits - nbits;
      reg14++;
      // get@351
      // set@352
      out.set(pout, base.get(buf >> curbits && mask));
    }
    if (curbits > 0) {
      reg14++;
      // get@351
      // set@352
      out.set(reg14, base.get(buf << nbits - curbits && mask));
    }
    return out;
  }

  function initTable() {
    var tbl = new hl.types.ArrayBytes_Int@28();
    while (256 > 0) {
      var i = 0;
      i++;
      if (tbl.length <= i) {
        // __expand@332
        tbl.__expand(i);
      }
      tbl.bytes[i << 2] = -1;
    }
    while (this.base.length > 0) {
      i = 0;
      i++;
      // get@351
      if (tbl.length <= this.base.get(i)) {
        // __expand@332
        tbl.__expand(this.base.get(i));
      }
      tbl.bytes[this.base.get(i) << 2] = i;
    }
    this.tbl = tbl;
  }

  function decodeBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    var nbits = this.nbits;
    var base = this.base;
    if (this.tbl == null) {
      // initTable@397
      this.initTable();
    }
    var tbl = this.tbl;
    var size = b.length * nbits >> 3;
    // alloc@350
    var out = alloc(size);
    var buf = 0;
    var curbits = 0;
    var pin = 0;
    var pout = 0;
    while (size > pout) {
      while (8 > curbits) {
        curbits = curbits + nbits;
        buf = buf << nbits;
        reg12++;
        // get@351
        if (tbl.length <= b.get(pin)) {
          var i = 0;
        }
        i = tbl.bytes[i << 2];
        if (i == -1) {
          // thrown@23
          throw thrown("BaseCode : invalid encoded char")
        }
        buf = buf || i;
      }
      curbits = curbits - 8;
      reg12++;
      // set@352
      out.set(pout, buf >> curbits && 255);
    }
    return out;
  }

  function decodeString(_: <none>): <none> {
    // ofString@368
    // decodeBytes@398
    // toString@365
    return this.decodeBytes(ofString(s, null)).toString();
  }
}

