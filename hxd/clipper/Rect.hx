// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.clipper.Rect {
  var left: Int;
  var top: Int;
  var right: Int;
  var bottom: Int;

  static function __constructor__(l: hxd.clipper.Rect, t: other, r: other, b: other, _: other) {
    l = if (l == null) {
      0;
    } else {
      l;
    };
    t = if (t == null) {
      0;
    } else {
      t;
    };
    r = if (r == null) {
      0;
    } else {
      r;
    };
    b = if (b == null) {
      0;
    } else {
      b;
    };
    this.left = l;
    this.top = t;
    this.right = r;
    this.bottom = b;
  }
}

class hxd.clipper.$Rect extends hl.Class {

  dynamic function __constructor__(t: other, r: other, b: other, _: other) {
    l = if (l == null) {
      0;
    } else {
      l;
    };
    t = if (t == null) {
      0;
    } else {
      t;
    };
    r = if (r == null) {
      0;
    } else {
      r;
    };
    b = if (b == null) {
      0;
    } else {
      b;
    };
    this.left = l;
    this.top = t;
    this.right = r;
    this.bottom = b;
  }
}

