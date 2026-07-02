// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.BitmapComp extends h2d.domkit.DrawableComp {
  var src: h2d.Tile;
  var srcPos: other;
  var srcFlipX: other;
  var srcFlipY: other;
  var srcPosX: other;
  var srcPosY: other;
  var width: other;
  var height: other;
  var : other;
  static var ref: domkit.CompBitmap;

  static function set_src(o: h2d.Bitmap, t: h2d.Tile) {
    if (t == null) {
      // fromColor@8485
    }
    // set_tile@10266
  }

  static function set_srcPosY(o: h2d.Bitmap, y: Int) {
    // setTilePosY@18464
    // set_tile@10266
  }

  static function setTileFlipX(t: h2d.Tile, b: Bool): h2d.Tile {
    if (t == null) {
      return null;
    }
    var xFlip = true;
    xFlip = false;
    if (xFlip != b) {
      // clone@8474
      t = t.clone();
      var tmp = t.u;
      t.u = t.u2;
      t.u2 = tmp;
    }
    return t;
  }

  static function create(parent: h2d.Object): h2d.Bitmap {
    return new h2d.Bitmap@1107([missing expr], parent);
  }

  static function set_srcFlipY(o: h2d.Bitmap, b: Bool) {
    // setTileFlipY@18786
    // set_tile@10266
  }

  static function set_srcPos(o: h2d.Bitmap, pos: other) {
    // setTilePos@18460
    // set_tile@10266
  }

  static function set_srcFlipX(o: h2d.Bitmap, b: Bool) {
    // setTileFlipX@18784
    // set_tile@10266
  }

  static function setTilePos(t: h2d.Tile, pos: other): h2d.Tile {
    if (t == null) {
      return null;
    }
    if (pos == null) {
      new dynobj@10325()["p"] = 0;
      pos = new dynobj@10325();
    }
    var tex = t.innerTex;
    // clone@8474
    t = t.clone();
    if (pos.y == null) {
      // math_ceil@621
      // math_floor@619
    }
    if (math_ceil(t.width + t.x) - math_floor(t.x) == tex.width) {
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      t.setPosition(0, pos.p * math_ceil(t.height + t.y) - math_floor(t.y));
    } else {
      // math_ceil@621
      // math_floor@619
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      t.setPosition(pos.p * math_ceil(t.width + t.x) - math_floor(t.x), pos.y * math_ceil(t.height + t.y) - math_floor(t.y));
    }
    return t;
  }

  static function setTileFlipY(t: h2d.Tile, b: Bool): h2d.Tile {
    if (t == null) {
      return null;
    }
    var yFlip = true;
    yFlip = false;
    if (yFlip != b) {
      // clone@8474
      t = t.clone();
      var tmp = t.v;
      t.v = t.v2;
      t.v2 = tmp;
    }
    return t;
  }

  static function __constructor__(_: h2d.domkit.BitmapComp) {
    // __constructor__@18776
    __constructor__(this);
  }

  static function set_height(o: h2d.Bitmap, v: other) {
    // set_height@10265
  }

  static function setTilePosX(t: h2d.Tile, x: Int): h2d.Tile {
    if (t == null) {
      return null;
    }
    // clone@8474
    t = t.clone();
    // math_ceil@621
    // math_floor@619
    // math_floor@619
    // setPosition@8469
    t.setPosition(x * math_ceil(t.width + t.x) - math_floor(t.x), math_floor(t.y));
    return t;
  }

  static function setTilePosY(t: h2d.Tile, y: Int): h2d.Tile {
    if (t == null) {
      return null;
    }
    // clone@8474
    t = t.clone();
    // math_floor@619
    // math_ceil@621
    // math_floor@619
    // setPosition@8469
    t.setPosition(math_floor(t.x), y * math_ceil(t.height + t.y) - math_floor(t.y));
    return t;
  }

  static function set_width(o: h2d.Bitmap, v: other) {
    // set_width@10264
  }

  static function set_srcPosX(o: h2d.Bitmap, x: Int) {
    // setTilePosX@18462
    // set_tile@10266
  }
}

