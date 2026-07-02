// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Sphere extends hl.Class {

  dynamic function __constructor__(segsW: other, segsH: other, portion: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    segsW = if (segsW == null) {
      8;
    } else {
      segsW;
    };
    segsH = if (segsH == null) {
      6;
    } else {
      segsH;
    };
    portion = if (portion == null) {
      1;
    } else {
      portion;
    };
    this.ray = ray;
    this.segsH = segsH;
    this.segsW = segsW;
    this.portion = portion;
    var dp = $Math.PI * 2 / segsW;
    // alloc_array@333
    // <none>@334
    var pts = <none>(alloc_array([missing expr], 0));
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    while (segsH + 1 > 0) {
      var y = 0;
      y++;
      var t = y / segsH * $Math.PI * portion;
      // math_sin@16701
      var st = math_sin(t);
      // math_cos@16700
      var pz = math_cos(t);
      var p = 0;
      var x = 0;
      while (segsW + 1 > x) {
        x++;
        // math_cos@16700
        var px = st * math_cos(p);
        // math_sin@16701
        var py = st * math_sin(p);
        // push@64
        p = p + dp;
      }
    }
    while (segsH > 0) {
      y = 0;
      y++;
      while (segsW > 0) {
        x = 0;
        x++;
        var v1 = x + 1 + y * reg29 + 1;
        var v2 = x + y * reg29 + 1;
        var v3 = x + y + 1 * reg29 + 1;
        var v4 = x + 1 + y + 1 * reg29 + 1;
        if (y != 0) {
          // push@234
          // push@234
          // push@234
        }
        if (y == reg20 - 1) {
        }
        if (portion != 1) {
          // push@234
          // push@234
          // push@234
        }
      }
    }
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }

  dynamic function defaultUnitSphere(): h3d.prim.Sphere {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var s = engine.resCache.get(h3d.prim.$Sphere);
    if (s != null) {
      return s;
    }
    s = new h3d.prim.Sphere@4977(1, 16, 16, null);
    s = new h3d.prim.Sphere@4977();
    // addUVs@23885
    s.addUVs();
    // set@2567
    engine.resCache.set(h3d.prim.$Sphere, s);
    return s;
  }
}

class h3d.prim.Sphere extends h3d.prim.Polygon {
  var ray: Float;
  var segsH: Int;
  var segsW: Int;
  var portion: Float;

  static function __constructor__(ray: h3d.prim.Sphere, segsW: other, segsH: other, portion: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    segsW = if (segsW == null) {
      8;
    } else {
      segsW;
    };
    segsH = if (segsH == null) {
      6;
    } else {
      segsH;
    };
    portion = if (portion == null) {
      1;
    } else {
      portion;
    };
    this.ray = ray;
    this.segsH = segsH;
    this.segsW = segsW;
    this.portion = portion;
    var dp = $Math.PI * 2 / segsW;
    // alloc_array@333
    // <none>@334
    var pts = <none>(alloc_array([missing expr], 0));
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    while (segsH + 1 > 0) {
      var y = 0;
      y++;
      var t = y / segsH * $Math.PI * portion;
      // math_sin@16701
      var st = math_sin(t);
      // math_cos@16700
      var pz = math_cos(t);
      var p = 0;
      var x = 0;
      while (segsW + 1 > x) {
        x++;
        // math_cos@16700
        var px = st * math_cos(p);
        // math_sin@16701
        var py = st * math_sin(p);
        // push@64
        p = p + dp;
      }
    }
    while (segsH > 0) {
      y = 0;
      y++;
      while (segsW > 0) {
        x = 0;
        x++;
        var v1 = x + 1 + y * reg29 + 1;
        var v2 = x + y * reg29 + 1;
        var v3 = x + y + 1 * reg29 + 1;
        var v4 = x + 1 + y + 1 * reg29 + 1;
        if (y != 0) {
          // push@234
          // push@234
          // push@234
        }
        if (y == reg20 - 1) {
        }
        if (portion != 1) {
          // push@234
          // push@234
          // push@234
        }
      }
    }
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }

  static function defaultUnitSphere(): h3d.prim.Sphere {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var s = engine.resCache.get(h3d.prim.$Sphere);
    if (s != null) {
      return s;
    }
    s = new h3d.prim.Sphere@4977(1, 16, 16, null);
    s = new h3d.prim.Sphere@4977();
    // addUVs@23885
    s.addUVs();
    // set@2567
    engine.resCache.set(h3d.prim.$Sphere, s);
    return s;
  }

  function getCollider(): h3d.col.Collider {
    return new h3d.col.Sphere@953(this.translatedX, this.translatedY, this.translatedZ, this.ray * this.scaled);
  }

  function addNormals() {
    this.normals = this.points;
  }

  function addUVs() {
    // alloc_array@333
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 0));
    while (this.segsH + 1 > 0) {
      var y = 0;
      y++;
      while (this.segsW + 1 > 0) {
        var x = 0;
        x++;
        // push@64
      }
    }
  }
}

