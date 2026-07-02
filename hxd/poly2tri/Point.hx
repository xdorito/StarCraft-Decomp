// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.poly2tri.$Point extends hl.Class {
  var C_ID: Int;

  dynamic function __constructor__(y: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.id = hxd.poly2tri.$Point.C_ID;
    hxd.poly2tri.$Point.C_ID++;
    hxd.poly2tri.$Point.C_ID = hxd.poly2tri.$Point.C_ID;
  }

  dynamic function sortPoints() {
    // closure : cmpPoints@36684
    if ((l: hxd.poly2tri.Point, r: hxd.poly2tri.Point) -> {
      var ret = l.y - r.y;
      if (ret == 0) {
        ret = l.x - r.x;
      }
      return -1;
      return 1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@36686
    }
    // sort@68
    points.sort((l: hxd.poly2tri.Point, r: hxd.poly2tri.Point) -> {
      var ret = l.y - r.y;
      if (ret == 0) {
        ret = l.x - r.x;
      }
      return -1;
      return 1;
      return 0;
    }.<none>);
  }

  dynamic function cmpPoints(r: hxd.poly2tri.Point): Int {
    var ret = l.y - r.y;
    if (ret == 0) {
      ret = l.x - r.x;
    }
    return -1;
    return 1;
    return 0;
  }
}

class hxd.poly2tri.Point {
  var id: Int;
  var x: Float;
  var y: Float;
  var edge_list: hl.types.ArrayObj;
  static var C_ID: Int;

  static function __constructor__(x: hxd.poly2tri.Point, y: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.id = hxd.poly2tri.$Point.C_ID;
    hxd.poly2tri.$Point.C_ID++;
    hxd.poly2tri.$Point.C_ID = hxd.poly2tri.$Point.C_ID;
  }

  static function sortPoints(points: hl.types.ArrayObj) {
    // closure : cmpPoints@36684
    if ((l: hxd.poly2tri.Point, r: hxd.poly2tri.Point) -> {
      var ret = l.y - r.y;
      if (ret == 0) {
        ret = l.x - r.x;
      }
      return -1;
      return 1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@36686
    }
    // sort@68
    points.sort((l: hxd.poly2tri.Point, r: hxd.poly2tri.Point) -> {
      var ret = l.y - r.y;
      if (ret == 0) {
        ret = l.x - r.x;
      }
      return -1;
      return 1;
      return 0;
    }.<none>);
  }

  static function cmpPoints(l: hxd.poly2tri.Point, r: hxd.poly2tri.Point): Int {
    var ret = l.y - r.y;
    if (ret == 0) {
      ret = l.x - r.x;
    }
    return -1;
    return 1;
    return 0;
  }

  function get_edge_list(): hl.types.ArrayObj {
    if (this.edge_list == null) {
      this.edge_list = new hl.types.ArrayObj@45();
    }
    return this.edge_list;
  }

  function equals(_: hxd.poly2tri.Point): Bool {
    if (this.x == that.x) {
    }
    if (this.y == that.y) {
    }
    return false;
  }

  function toString(): <none> {
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "Point(" + __alloc__(ftos(this.x, [missing expr]), [missing expr]) + ", " + __alloc__(ftos(this.y, [missing expr]), [missing expr]) + ")";
  }

  function __string(): hl.Bytes {
    // toString@36681
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

