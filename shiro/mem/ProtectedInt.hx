// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.mem.$ProtectedInt extends hl.Class {
  var salt: Int;

  dynamic function initSalt(): Int {
    while (2 > s) {
      // random@386
      var s = random(0) + 2;
    }
    return s;
  }

  dynamic function __constructor__(_: Int) {
    this.realValue = {v: 0};
    // set_value@37774
  }
}

class shiro.mem.ProtectedInt {
  var realValue: other;
  var checkSum: Int;
  static var salt: Int;

  static function initSalt(): Int {
    while (2 > s) {
      // random@386
      var s = random(0) + 2;
    }
    return s;
  }

  static function __constructor__(v: shiro.mem.ProtectedInt, _: Int) {
    this.realValue = {v: 0};
    // set_value@37774
  }

  function set_value(_: Int): Int {
    this.realValue = {v: v};
    this.checkSum = v ^ shiro.mem.$ProtectedInt.salt;
    return v;
  }

  function get_value(): Int {
    if (this.realValue.v ^ shiro.mem.$ProtectedInt.salt != this.checkSum) {
      this.realValue = {v: 0};
    }
    return this.realValue.v;
  }
}

static function <none>(): Int {
  while (2 > random(0) + 2) {
    // random@386
  }
  return random(0) + 2;
}

