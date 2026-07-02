// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Cylinder extends hl.Class {

  dynamic function __constructor__(ray: Int, height: other, centered: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    height = if (height == null) {
      1;
    } else {
      height;
    };
    centered = if (centered == null) {
      false;
    } else {
      centered;
    };
    this.ray = ray;
    this.height = height;
    this.centered = centered;
    var pts = new hl.types.ArrayObj@45();
    var normals = new hl.types.ArrayObj@45();
    var ds = $Math.PI * 2 / segs;
    this.segs = segs;
    var z0 = if (this.centered) {
      -this.height * 0.5;
    } else {
      0;
    };
    var z1 = if (this.centered) {
      if (this.centered) {
      }
      -0;
    } else {
      this.height;
    };
    while (segs > 0) {
      var s = 0;
      s++;
      var a = s * ds;
      var a2 = s + 1 * ds;
      // math_cos@16700
      var x = math_cos(a) * ray;
      // math_sin@16701
      var y = math_sin(a) * ray;
      // math_cos@16700
      var x2 = math_cos(a2) * ray;
      // math_sin@16701
      var y2 = math_sin(a2) * ray;
      // push@64
      // push@64
      // push@64
      // push@64
      var n0 = new h3d.VectorImpl@664([missing expr], [missing expr], 0);
      var n1 = new h3d.VectorImpl@664([missing expr], [missing expr], 0);
      // push@64
      // push@64
      // push@64
      // push@64
    }
    // __constructor__@29724
    __constructor__(this, pts, null, normals);
  }

  dynamic function defaultUnitCylinder(): h3d.prim.Cylinder {
    segs = if (segs == null) {
      16;
    } else {
      segs;
    };
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var c = engine.resCache.get(h3d.prim.$Cylinder);
    if (c != null) {
      return c;
    }
    c = new h3d.prim.Cylinder@5966(segs, 0.5, null, null);
    c = new h3d.prim.Cylinder@5966();
    // set@2567
    engine.resCache.set(h3d.prim.$Cylinder, c);
    return c;
  }
}

class h3d.prim.Cylinder extends h3d.prim.Quads {
  var ray: Float;
  var height: Float;
  var centered: Bool;
  var segs: Int;

  static function __constructor__(segs: h3d.prim.Cylinder, ray: Int, height: other, centered: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    height = if (height == null) {
      1;
    } else {
      height;
    };
    centered = if (centered == null) {
      false;
    } else {
      centered;
    };
    this.ray = ray;
    this.height = height;
    this.centered = centered;
    var pts = new hl.types.ArrayObj@45();
    var normals = new hl.types.ArrayObj@45();
    var ds = $Math.PI * 2 / segs;
    this.segs = segs;
    var z0 = if (this.centered) {
      -this.height * 0.5;
    } else {
      0;
    };
    var z1 = if (this.centered) {
      if (this.centered) {
      }
      -0;
    } else {
      this.height;
    };
    while (segs > 0) {
      var s = 0;
      s++;
      var a = s * ds;
      var a2 = s + 1 * ds;
      // math_cos@16700
      var x = math_cos(a) * ray;
      // math_sin@16701
      var y = math_sin(a) * ray;
      // math_cos@16700
      var x2 = math_cos(a2) * ray;
      // math_sin@16701
      var y2 = math_sin(a2) * ray;
      // push@64
      // push@64
      // push@64
      // push@64
      var n0 = new h3d.VectorImpl@664([missing expr], [missing expr], 0);
      var n1 = new h3d.VectorImpl@664([missing expr], [missing expr], 0);
      // push@64
      // push@64
      // push@64
      // push@64
    }
    // __constructor__@29724
    __constructor__(this, pts, null, normals);
  }

  static function defaultUnitCylinder(segs: other): h3d.prim.Cylinder {
    segs = if (segs == null) {
      16;
    } else {
      segs;
    };
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var c = engine.resCache.get(h3d.prim.$Cylinder);
    if (c != null) {
      return c;
    }
    c = new h3d.prim.Cylinder@5966(segs, 0.5, null, null);
    c = new h3d.prim.Cylinder@5966();
    // set@2567
    engine.resCache.set(h3d.prim.$Cylinder, c);
    return c;
  }

  function getCollider(): h3d.col.Collider {
    if (this.centered) {
    }
    if (this.centered) {
      if (this.centered) {
      }
    }
    return new h3d.col.Cylinder@7401(new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, this.height), this.ray);
  }

  function addUVs() {
    this.uvs = new hl.types.ArrayObj@45();
    while (this.segs > 0) {
      var s = 0;
      s++;
      var u = s / this.segs;
      var u2 = s + 1 / this.segs;
      // push@64
      // push@64
      // push@64
      // push@64
    }
  }

  function getMinZ(): Float {
    if (this.centered) {
      return -this.height * 0.5;
    }
    return 0;
  }

  function getMaxZ(): Float {
    if (this.centered) {
      if (this.centered) {
      }
      return -0;
    }
    return this.height;
  }
}

