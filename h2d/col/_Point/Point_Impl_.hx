// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._Point.Point_Impl_ {

  static function _hx_new(x: other, y: other): h2d.col.PointImpl {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    return new h2d.col.PointImpl@447(x, y);
  }

  static function scaled(this: h2d.col.PointImpl, v: Float): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x * v, this.y * v);
  }

  static function scale(this: h2d.col.PointImpl, v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
  }

  static function sub(this: h2d.col.PointImpl, p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x - p.x, this.y - p.y);
  }

  static function add(this: h2d.col.PointImpl, p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x + p.x, this.y + p.y);
  }

  static function transformed(this: h2d.col.PointImpl, m: h2d.col.Matrix): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(m.a * this.x + m.c * this.y + m.x, m.b * this.x + m.d * this.y + m.y);
  }

  static function transform(this: h2d.col.PointImpl, m: h2d.col.Matrix) {
    this.x = m.a * this.x + m.c * this.y + m.x;
    this.y = m.b * this.x + m.d * this.y + m.y;
  }

  static function scaledInv(f: Float, p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(p.x * f, p.y * f);
  }
}

