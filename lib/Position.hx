// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.Position {
  var lat: Float;
  var lon: Float;
  var size: Float;
  var idx: Int;

  static function __constructor__(lat: lib.Position, lon: Float, size: Float, idx: Float, _: Int) {
    this.lat = lat;
    this.lon = lon;
    this.size = size;
    this.idx = idx;
  }
}

