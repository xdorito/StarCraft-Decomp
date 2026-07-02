// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._Segments.Segments_Impl_ {

  static function iterator(this: hl.types.ArrayObj): hxd.impl.ArrayIterator_h2d_col_Segment {
    return new hxd.impl.ArrayIterator_h2d_col_Segment@9064(this);
  }

  static function containsPoint(this: hl.types.ArrayObj, p: h2d.col.PointImpl, isConvex: Bool): Bool {
    if (isConvex) {
      while (this.length > 0) {
        if (this.length <= 0) {
          var s = null;
        }
        s = this.array[0];
        0++;
        return false;
      }
    } else {
      // thrown@23
      throw thrown("TODO")
    }
    return true;
  }

  static function distanceSq(this: hl.types.ArrayObj, p: h2d.col.PointImpl): Float {
    var dmin = 100000000000000000000;
    while (this.length > 0) {
      if (this.length <= 0) {
        var s = null;
      }
      s = this.array[0];
      0++;
      var d = p.x - s.x * p.x - s.x + p.y - s.y * p.y - s.y;
      d = p.x - s.x + s.dx * p.x - s.x + s.dx + p.y - s.y + s.dy * p.y - s.y + s.dy;
      d = s.x + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dx - p.x * s.x + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dx - p.x + s.y + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dy - p.y * s.y + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dy - p.y;
      dmin = d;
    }
    return dmin;
  }

  static function distance(this: hl.types.ArrayObj, p: h2d.col.PointImpl): Float {
    // distanceSq@29550
    // math_sqrt@15808
    return math_sqrt(distanceSq(this, p));
  }

  static function project(this: hl.types.ArrayObj, p: h2d.col.PointImpl): h2d.col.PointImpl {
    var dmin = 100000000000000000000;
    var smin = null;
    while (this.length > 0) {
      if (this.length <= 0) {
        var s = null;
      }
      s = this.array[0];
      0++;
      var d = p.x - s.x * p.x - s.x + p.y - s.y * p.y - s.y;
      d = p.x - s.x + s.dx * p.x - s.x + s.dx + p.y - s.y + s.dy * p.y - s.y + s.dy;
      d = s.x + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dx - p.x * s.x + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dx - p.x + s.y + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dy - p.y * s.y + p.x - s.x * s.dx + p.y - s.y * s.dy * s.invLenSq * s.dy - p.y;
      dmin = d;
      smin = s;
    }
    if (null == null) {
    }
    new h2d.col.PointImpl@447(0, 0).x = smin.x;
    new h2d.col.PointImpl@447(0, 0).y = smin.y;
    new h2d.col.PointImpl@447(0, 0).x = smin.x + smin.dx;
    new h2d.col.PointImpl@447(0, 0).y = smin.y + smin.dy;
    new h2d.col.PointImpl@447(0, 0).x = smin.x + p.x - smin.x * smin.dx + p.y - smin.y * smin.dy * smin.invLenSq * smin.dx;
    new h2d.col.PointImpl@447(0, 0).y = smin.y + p.x - smin.x * smin.dx + p.y - smin.y * smin.dy * smin.invLenSq * smin.dy;
    return new h2d.col.PointImpl@447(0, 0);
  }

  static function toPolygon(this: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.length > 0) {
      if (this.length <= 0) {
        var s = null;
      }
      s = this.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function get_length(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function get_segments(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
  }
}

