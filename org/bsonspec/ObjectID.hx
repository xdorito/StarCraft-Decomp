// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.bsonspec.$ObjectID extends hl.Class {
  var pid: Int;
  var sequence: Int;
  var machine: haxe.io.Bytes;

  dynamic function __constructor__(_: haxe.io.Input) {
    if (input == null) {
      var out = new haxe.io.BytesOutput@6880();
      // set_bigEndian@465
      // getTime@418
      // math_floor@619
      // writeInt32@473
      out.writeInt32(math_floor(now().getTime() / 1000));
      // writeBytes@16675
      // writeUInt16@471
      out.writeUInt16(org.bsonspec.$ObjectID.pid);
      reg11++;
      org.bsonspec.$ObjectID.sequence = reg11;
      // writeUInt24@472
      out.writeUInt24(org.bsonspec.$ObjectID.sequence);
      if (org.bsonspec.$ObjectID.sequence > 16777215) {
        org.bsonspec.$ObjectID.sequence = 0;
      }
      // getBytes@16676
      this.bytes = out.getBytes();
    } else {
      // read@14340
      this.bytes = input.read(12);
    }
  }

  dynamic function fromString(): org.bsonspec.ObjectID {
    var r = new org.bsonspec.ObjectID@3901(null);
    var i = 0;
    while (s.length > i) {
      // substr@8
      // __add__@21
      // parseInt@389
      // set@352
      r.bytes.set(i >> 1, parseInt("0x" + s.substr(i, 2)));
      i = i + 2;
    }
    return r;
  }
}

class org.bsonspec.ObjectID {
  var bytes: haxe.io.Bytes;
  static var pid: Int;
  static var sequence: Int;
  static var machine: haxe.io.Bytes;

  static function __constructor__(input: org.bsonspec.ObjectID, _: haxe.io.Input) {
    if (input == null) {
      var out = new haxe.io.BytesOutput@6880();
      // set_bigEndian@465
      // getTime@418
      // math_floor@619
      // writeInt32@473
      out.writeInt32(math_floor(now().getTime() / 1000));
      // writeBytes@16675
      // writeUInt16@471
      out.writeUInt16(org.bsonspec.$ObjectID.pid);
      reg11++;
      org.bsonspec.$ObjectID.sequence = reg11;
      // writeUInt24@472
      out.writeUInt24(org.bsonspec.$ObjectID.sequence);
      if (org.bsonspec.$ObjectID.sequence > 16777215) {
        org.bsonspec.$ObjectID.sequence = 0;
      }
      // getBytes@16676
      this.bytes = out.getBytes();
    } else {
      // read@14340
      this.bytes = input.read(12);
    }
  }

  static function fromString(s: <none>): org.bsonspec.ObjectID {
    var r = new org.bsonspec.ObjectID@3901(null);
    var i = 0;
    while (s.length > i) {
      // substr@8
      // __add__@21
      // parseInt@389
      // set@352
      r.bytes.set(i >> 1, parseInt("0x" + s.substr(i, 2)));
      i = i + 2;
    }
    return r;
  }

  function toString(): <none> {
    // toHex@366
    // __add__@21
    // __add__@21
    return "ObjectID("" + this.bytes.toHex() + "")";
  }

  function __string(): hl.Bytes {
    // toString@19252
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

