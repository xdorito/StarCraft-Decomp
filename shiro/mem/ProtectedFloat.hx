// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.mem.$ProtectedFloat extends hl.Class {

  dynamic function __constructor__(_: Float) {
    // random@386
    // random@386
    this.salt = random(2) << 32 || random(2);
    // alloc@350
    this.checkSum = alloc(8);
    this.realValue = {v: 0};
    // set_value@37771
  }
}

class shiro.mem.ProtectedFloat {
  var realValue: other;
  var checkSum: haxe.io.Bytes;
  var salt: other;

  static function __constructor__(v: shiro.mem.ProtectedFloat, _: Float) {
    // random@386
    // random@386
    this.salt = random(2) << 32 || random(2);
    // alloc@350
    this.checkSum = alloc(8);
    this.realValue = {v: 0};
    // set_value@37771
  }

  function set_value(_: Float): Float {
    this.realValue = {v: v};
    // setDouble@359
    this.checkSum.setDouble(0, v);
    // getInt64@362
    // setInt32@363
    this.checkSum.setInt32(4, this.checkSum.getInt64(0) ^ this.salt >> 32);
    // setInt32@363
    this.checkSum.setInt32(0, this.checkSum.getInt64(0) ^ this.salt);
    return v;
  }

  function get_value(): Float {
    // alloc@350
    var chk = alloc(8);
    // getInt64@362
    // setInt32@363
    chk.setInt32(4, this.checkSum.getInt64(0) ^ this.salt >> 32);
    // setInt32@363
    chk.setInt32(0, this.checkSum.getInt64(0) ^ this.salt);
    // getDouble@357
    if (this.realValue.v != chk.getDouble(0)) {
      this.realValue = {v: 0};
    }
    return this.realValue.v;
  }
}

