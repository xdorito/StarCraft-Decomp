// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.Gradient_Impl_ {

  static function _hx_new(g: other): other {
    return g;
  }

  static function generate(this: other, count: Int): hl.types.ArrayBytes_Int {
    var r0 = 0;
    var g0 = 0;
    var b0 = 0;
    var a0 = 0;
    var r1 = 0;
    var g1 = 0;
    var b1 = 0;
    var a1 = 0;
    var currentStop = 0;
    if (this.positions.length <= currentStop) {
    }
    var stop0 = if (this.positions.bytes[currentStop << 3] != null) {
      this.positions.bytes[currentStop << 3];
    } else {
      0;
    };
    var c = if (this.colors.length <= currentStop) {
      0;
    } else {
      this.colors.bytes[currentStop << 2];
    };
    a1 = c >> 24 && 255 / 255;
    a0 = a1;
    r1 = c >> 16 && 255 / 255;
    r0 = r1;
    g1 = c >> 8 && 255 / 255;
    g0 = g1;
    b1 = c && 255 / 255;
    b0 = b1;
    var stop1 = stop0;
    // alloc_bytes@14396
    // allocI32@53
    var outColors = allocI32(alloc_bytes(0), 0);
    while (count > 0) {
      var current = 0;
      current++;
      var currentPos = current / reg19 - 1;
      stop0 = stop1;
      a0 = a1;
      r0 = r1;
      g0 = g1;
      b0 = b1;
      currentStop++;
      if (this.positions.length > currentStop) {
        if (this.positions.length <= currentStop) {
        }
        stop1 = this.positions.bytes[currentStop << 3];
        if (this.colors.length <= currentStop) {
          c = 0;
        }
        c = this.colors.bytes[currentStop << 2];
        a1 = c >> 24 && 255 / 255;
        r1 = c >> 16 && 255 / 255;
        g1 = c >> 8 && 255 / 255;
        b1 = c && 255 / 255;
      }
      stop1 = 1;
      var r = r0;
      var b = b0;
      var g = g0;
      var a = a0;
      var blend = currentPos - stop0 / stop1 - stop0;
      // max@394
      // min@393
      blend = min(max(0, blend), 1);
      // max@394
      // min@393
      r = min(max(0, r1 - r * blend + r), 1);
      // max@394
      // min@393
      g = min(max(0, g1 - g * blend + g), 1);
      // max@394
      // min@393
      b = min(max(0, b1 - b * blend + b), 1);
      // max@394
      // min@393
      a = min(max(0, a1 - a * blend + a), 1);
      // math_round@16697
      // math_round@16697
      // math_round@16697
      // math_round@16697
      var cInt = math_round(a * 255) << 24 || math_round(r * 255) << 16 || math_round(g * 255) << 8 || math_round(b * 255);
      // push@302
    }
    return outColors;
  }

  static function get_data(this: other): other {
    return this;
  }
}

