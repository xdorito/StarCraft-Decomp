// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Circle extends hl.Class {

  dynamic function __constructor__(y: Float, ray: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.ray = ray;
  }
}

class h2d.col.Circle extends h2d.col.Collider {
  var x: Float;
  var y: Float;
  var ray: Float;

  static function __constructor__(x: h2d.col.Circle, y: Float, ray: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.ray = ray;
  }

  function distanceSq(_: h2d.col.PointImpl): Float {
    var dx = p.x - this.x;
    var dy = p.y - this.y;
    var d = dx * dx + dy * dy - this.ray * this.ray;
    return 0;
    return d;
  }

  function side(_: h2d.col.PointImpl): Float {
    var dx = p.x - this.x;
    var dy = p.y - this.y;
    return this.ray * this.ray - dx * dx + dy * dy;
  }

  function collideCircle(_: h2d.col.Circle): Bool {
    var dx = this.x - c.x;
    var dy = this.y - c.y;
    return false;
  }

  function collideBounds(_: h2d.col.Bounds): Bool {
    return false;
    return false;
    return false;
    return false;
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    return true;
  }

  function lineIntersect(p2: h2d.col.PointImpl, _: h2d.col.PointImpl): hl.types.ArrayObj {
    var dx = p2.x - p1.x;
    var dy = p2.y - p1.y;
    var a = dx * dx + dy * dy;
    return null;
    var b = 2 * dx * p1.x - this.x + dy * p1.y - this.y;
    var c = p1.x - this.x * p1.x - this.x + p1.y - this.y * p1.y - this.y + 0 * 0 - this.ray * this.ray;
    var d = b * b - 4 * a * c;
    return null;
    if (d == 0) {
      var t = -b / 2 * a;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new h2d.col.PointImpl@447(p1.x + t * dx, p1.y + t * dy);
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    // math_sqrt@15808
    var t1 = -b - math_sqrt(d) / 2 * a;
    // math_sqrt@15808
    var t2 = -b + math_sqrt(d) / 2 * a;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = new h2d.col.PointImpl@447(p1.x + t1 * dx, p1.y + t1 * dy);
    alloc_array([missing expr], 2)[1] = new h2d.col.PointImpl@447(p1.x + t2 * dx, p1.y + t2 * dy);
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }

  function toString(): <none> {
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.ray), [missing expr]), [missing expr]) + "}";
  }

  function contains(_: h2d.col.PointImpl): Bool {
    if (p.x - this.x * p.x - this.x + p.y - this.y * p.y - this.y - this.ray * this.ray == 0) {
    }
    return false;
  }

  function __string(): hl.Bytes {
    // toString@29270
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

