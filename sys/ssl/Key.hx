// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.ssl.$Key extends hl.Class {

  dynamic function readPEM(isPublic: Bool, pass: <none>): sys.ssl.Key {
    if (pass == null) {
    }
    return new sys.ssl.Key@3448([missing expr]);
  }

  dynamic function __constructor__(_: other) {
    this.__k = k;
  }
}

class sys.ssl.Key {
  var __k: other;

  static function readPEM(data: <none>, isPublic: Bool, pass: <none>): sys.ssl.Key {
    if (pass == null) {
    }
    return new sys.ssl.Key@3448([missing expr]);
  }

  static function __constructor__(k: sys.ssl.Key, _: other) {
    this.__k = k;
  }
}

