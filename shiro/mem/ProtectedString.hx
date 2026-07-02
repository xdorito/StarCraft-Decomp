// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.mem.$ProtectedString extends hl.Class {
  var salt: <none>;
  var CODE: <none>;

  dynamic function __constructor__(_: <none>) {
    this.realValue = {v: ""};
    // set_value@404
  }

  dynamic function compilerDecrypt(): <none> {
    var code = new haxe.crypto.BaseCode@10306([missing expr]);
    try {
      // decodeString@399
      var out = code.decodeString(s);
    }
    // sys_exit@402
    sys_exit(1);
    out = null;
    try {
      // substr@8
      // decodeString@399
      var chk = code.decodeString(out.substr(out.length - 52, 52));
    }
    // sys_exit@402
    sys_exit(1);
    chk = null;
    // substr@8
    var str = out.substr(0, out.length - 52);
    // encode@403
    if (encode(str) != chk) {
      // sys_exit@402
      sys_exit(1);
    }
    return str;
  }
}

class shiro.mem.ProtectedString {
  var realValue: other;
  var checkSum: <none>;
  static var salt: <none>;
  static var CODE: <none>;

  static function __constructor__(v: shiro.mem.ProtectedString, _: <none>) {
    this.realValue = {v: ""};
    // set_value@404
  }

  static function compilerDecrypt(s: <none>): <none> {
    var code = new haxe.crypto.BaseCode@10306([missing expr]);
    try {
      // decodeString@399
      var out = code.decodeString(s);
    }
    // sys_exit@402
    sys_exit(1);
    out = null;
    try {
      // substr@8
      // decodeString@399
      var chk = code.decodeString(out.substr(out.length - 52, 52));
    }
    // sys_exit@402
    sys_exit(1);
    chk = null;
    // substr@8
    var str = out.substr(0, out.length - 52);
    // encode@403
    if (encode(str) != chk) {
      // sys_exit@402
      sys_exit(1);
    }
    return str;
  }

  function set_value(_: <none>): <none> {
    this.realValue = {v: v};
    // __add__@21
    // encode@403
    this.checkSum = encode(v + shiro.mem.$ProtectedString.salt);
    return v;
  }

  function get_value(): <none> {
    // __add__@21
    // encode@403
    if (encode(this.realValue.v + shiro.mem.$ProtectedString.salt) != this.checkSum) {
      this.realValue = {v: ""};
    }
    return this.realValue.v;
  }
}

static function <none>(): <none> {
  // alloc@350
  var buffer = alloc(32);
  while (32 > 0) {
    var i = 0;
    i++;
    while (2 > rnd) {
      // random@386
      var rnd = random(256);
    }
    // set@352
    buffer.set(i, rnd);
  }
  // toHex@366
  return buffer.toHex();
}

static function <none>(): <none> {
  var k = 48;
  var out = "";
  var i = 0;
  while (32 > i) {
    i++;
    while (true) {
      k = k * 31 ^ 83;
      var code = k && 255 % 52;
      if (26 > code) {
      }
      // fromCharCode@15
      var c = fromCharCode(65 + code - 26);
      // indexOf@5
      if (0 > out.indexOf(c, null)) {
        // __add__@21
        out = out + c;
        break;
      }
    }
  }
  return out;
}

