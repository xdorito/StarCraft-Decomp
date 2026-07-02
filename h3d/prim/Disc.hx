// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Disc extends hl.Class {

  dynamic function defaultUnitDisc(): h3d.prim.Disc {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var d = engine.resCache.get(h3d.prim.$Disc);
    if (d != null) {
      return d;
    }
    d = new h3d.prim.Disc@5970(null, null, null, null);
    d = new h3d.prim.Disc@5970();
    // set@2567
    engine.resCache.set(h3d.prim.$Disc, d);
    return d;
  }

  dynamic function __constructor__(segments: other, thetaStart: other, thetaLength: other, _: other) {
    radius = if (radius == null) {
      0.5;
    } else {
      radius;
    };
    segments = if (segments == null) {
      8;
    } else {
      segments;
    };
    thetaStart = if (thetaStart == null) {
      0;
    } else {
      thetaStart;
    };
    if (3 > segments) {
      segments = 3;
    }
    if (thetaLength == null) {
      thetaLength = $Math.PI * 2;
    }
    this.radius = radius;
    this.segments = segments;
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
    while (segments > 0) {
      var i = 0;
      i++;
      var a = thetaStart + i / reg20 * thetaLength;
      // push@64
      // push@234
      if (i == reg20 - 1) {
      }
      // push@234
      // push@234
    }
    // push@64
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }
}

class h3d.prim.Disc extends h3d.prim.Polygon {
  var radius: Float;
  var segments: Int;

  static function defaultUnitDisc(): h3d.prim.Disc {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var d = engine.resCache.get(h3d.prim.$Disc);
    if (d != null) {
      return d;
    }
    d = new h3d.prim.Disc@5970(null, null, null, null);
    d = new h3d.prim.Disc@5970();
    // set@2567
    engine.resCache.set(h3d.prim.$Disc, d);
    return d;
  }

  static function __constructor__(radius: h3d.prim.Disc, segments: other, thetaStart: other, thetaLength: other, _: other) {
    radius = if (radius == null) {
      0.5;
    } else {
      radius;
    };
    segments = if (segments == null) {
      8;
    } else {
      segments;
    };
    thetaStart = if (thetaStart == null) {
      0;
    } else {
      thetaStart;
    };
    if (3 > segments) {
      segments = 3;
    }
    if (thetaLength == null) {
      thetaLength = $Math.PI * 2;
    }
    this.radius = radius;
    this.segments = segments;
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
    while (segments > 0) {
      var i = 0;
      i++;
      var a = thetaStart + i / reg20 * thetaLength;
      // push@64
      // push@234
      if (i == reg20 - 1) {
      }
      // push@234
      // push@234
    }
    // push@64
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }

  function addUVs() {
    // alloc_array@333
    // <none>@334
    this.uvs = <none>(alloc_array([missing expr], 0));
    while (this.segments > 0) {
      var i = 0;
      i++;
      if (this.points.length <= i) {
      }
      if (this.points.length <= i) {
      }
      // push@64
    }
    // push@64
  }
}

