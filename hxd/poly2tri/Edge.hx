// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.poly2tri.$Edge extends hl.Class {

  dynamic function __constructor__(p2: hxd.poly2tri.Point, _: hxd.poly2tri.Point) {
    if (p1 != null) {
    }
    if (p2 == null) {
      // thrown@23
      throw thrown("Edge::new p1 or p2 is null")
    }
    var swap = false;
    swap = true;
    if (p1.y == p2.y) {
      if (p1.x == p2.x) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Edge::repeat points " + string(p1))
      }
    }
    swap = false;
    if (swap) {
      this.q = p1;
      this.p = p2;
    } else {
      this.p = p1;
      this.q = p2;
    }
    // get_edge_list@36679
    // push@64
  }
}

class hxd.poly2tri.Edge {
  var p: hxd.poly2tri.Point;
  var q: hxd.poly2tri.Point;

  static function __constructor__(p1: hxd.poly2tri.Edge, p2: hxd.poly2tri.Point, _: hxd.poly2tri.Point) {
    if (p1 != null) {
    }
    if (p2 == null) {
      // thrown@23
      throw thrown("Edge::new p1 or p2 is null")
    }
    var swap = false;
    swap = true;
    if (p1.y == p2.y) {
      if (p1.x == p2.x) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Edge::repeat points " + string(p1))
      }
    }
    swap = false;
    if (swap) {
      this.q = p1;
      this.p = p2;
    } else {
      this.p = p1;
      this.q = p2;
    }
    // get_edge_list@36679
    // push@64
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "Edge(" + string(this.p) + ", " + string(this.q) + ")";
  }

  function __string(): hl.Bytes {
    // toString@36677
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

