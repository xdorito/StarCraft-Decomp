// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.FileSignature {
  var path: <none>;
  var hash: <none>;

  static function __constructor__(path: hrt.prefab.l3d.modellibrary.FileSignature, _: <none>) {
    this.path = path;
    // __add__@21
    // getBytes@15993
    var content = getBytes("res/" + path);
    // make@16331
    // toHex@366
    this.hash = make(content).toHex();
  }
}

