// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.ssl.SNICbResult {
  var cert: other;
  var key: other;

  static function __constructor__(cert: sys.ssl.SNICbResult, key: sys.ssl.Certificate, _: sys.ssl.Key) {
    this.cert = cert.__x;
    this.key = key.__k;
  }
}

