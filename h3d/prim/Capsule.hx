// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Capsule extends hl.Class {

  dynamic function __constructor__(length: other, segs: other, axis: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    length = if (length == null) {
      1;
    } else {
      length;
    };
    segs = if (segs == null) {
      8;
    } else {
      segs;
    };
    axis = if (axis == null) {
      0;
    } else {
      axis;
    };
    this.ray = ray;
    this.length = length;
    this.segs = segs;
    var dp = $Math.PI / segs;
    // alloc_array@333
    // <none>@334
    var pts = <none>(alloc_array([missing expr], 0));
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    if (0 > 0) {
      if (0 > idx.length) {
        if (idx.length <= 0 - 1) {
          // __expand@264
          idx.__expand(0 - 1);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.normals = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = ray;
    // closure capture
    <construct0>().1 = segs;
    // closure capture
    <construct0>().2 = axis;
    // closure capture
    <construct0>().3 = dp;
    // closure capture
    <construct0>().4 = pts;
    // closure capture
    <construct0>().5 = idx;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@30425
    var halfSphere = (offset: other, offsetPhi: Float, _: Float) -> {
      var indexOffset = offset.4.length;
      while (offset.1 + 1 > 0) {
        var y = 0;
        y++;
        var t = y / offset.1 * $Math.PI;
        // math_sin@16701
        var st = math_sin(t);
        // math_cos@16700
        var pz = math_cos(t);
        var p = reg2;
        var x = 0;
        while (offset.1 + 1 > x) {
          x++;
          // math_cos@16700
          var px = st * math_cos(p);
          // math_sin@16701
          var py = st * math_sin(p);
          switch (offset.2) {
            case 0:
            case 1:
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
            case 2:
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
          }
          // push@64
          switch (offset.2) {
            case 0:
            case 1:
              new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).x;
              new h3d.VectorImpl@664(px, py, pz).z = new h3d.VectorImpl@664(px, py, pz).z;
              new h3d.VectorImpl@664(px, py, pz).x = -new h3d.VectorImpl@664(px, py, pz).y;
            case 2:
              new h3d.VectorImpl@664(px, py, pz).z = -new h3d.VectorImpl@664(px, py, pz).x;
              new h3d.VectorImpl@664(px, py, pz).x = new h3d.VectorImpl@664(px, py, pz).z;
              new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).y;
          }
          // push@64
          p = p + offset.3;
        }
      }
      while (offset.1 > 0) {
        y = 0;
        y++;
        while (offset.1 > 0) {
          x = 0;
          x++;
          var v1 = x + 1 + y * offset.1 + 1 + indexOffset;
          var v2 = x + y * offset.1 + 1 + indexOffset;
          var v3 = x + y + 1 * offset.1 + 1 + indexOffset;
          var v4 = x + 1 + y + 1 * offset.1 + 1 + indexOffset;
          if (y != 0) {
            // push@234
            // push@234
            // push@234
          }
          if (y != offset.1 - 1) {
            // push@234
            // push@234
            // push@234
          }
        }
      }
    };
    // closure capture
    <construct0>().0 = ray;
    // closure capture
    <construct0>().1 = length;
    // closure capture
    <construct0>().2 = segs;
    // closure capture
    <construct0>().3 = axis;
    // closure capture
    <construct0>().4 = pts;
    // closure capture
    <construct0>().5 = idx;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@30426
    var cylinder = (_: other) -> {
      var indexOffset = reg0.4.length;
      while (reg0.2 * 2 + 1 > 0) {
        var y = 0;
        y++;
        var t = y / reg0.2 * $Math.PI;
        // math_sin@16701
        var st = math_sin(t);
        // math_cos@16700
        var pz = math_cos(t);
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
          case 2:
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
          case 2:
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).x;
            new h3d.VectorImpl@664(0, st, pz).z = new h3d.VectorImpl@664(0, st, pz).z;
            new h3d.VectorImpl@664(0, st, pz).x = -new h3d.VectorImpl@664(0, st, pz).y;
          case 2:
            new h3d.VectorImpl@664(0, st, pz).z = -new h3d.VectorImpl@664(0, st, pz).x;
            new h3d.VectorImpl@664(0, st, pz).x = new h3d.VectorImpl@664(0, st, pz).z;
            new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).x;
            new h3d.VectorImpl@664(0, reg34, reg35).z = new h3d.VectorImpl@664(0, reg34, reg35).z;
            new h3d.VectorImpl@664(0, reg34, reg35).x = -new h3d.VectorImpl@664(0, reg34, reg35).y;
          case 2:
            new h3d.VectorImpl@664(0, reg34, reg35).z = -new h3d.VectorImpl@664(0, reg34, reg35).x;
            new h3d.VectorImpl@664(0, reg34, reg35).x = new h3d.VectorImpl@664(0, reg34, reg35).z;
            new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).y;
        }
        // push@64
      }
      while (reg0.2 * 2 > 0) {
        var x = 0;
        x++;
        var v0 = x * 2 + indexOffset;
        var v1 = x * 2 + 1 + indexOffset;
        var v2 = x * 2 + 2 + indexOffset;
        var v3 = x * 2 + 3 + indexOffset;
        // push@234
        // push@234
        // push@234
        // push@234
        // push@234
        // push@234
      }
    };
    halfSphere(-length * 0.5, $Math.PI * 0.5);
    halfSphere(length * 0.5, -$Math.PI * 0.5);
    cylinder();
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }

  dynamic function defaultUnitCapsule(): h3d.prim.Capsule {
    axis = if (axis == null) {
      0;
    } else {
      axis;
    };
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var axisCache = engine.resCache.get(h3d.prim.$Capsule);
    if (axisCache == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      axisCache = alloc(<none>(alloc_array([missing expr], 0)), true);
      // set@2567
      engine.resCache.set(h3d.prim.$Capsule, axisCache);
    }
    var s = axisCache.array(axis);
    if (s != null) {
      return s;
    }
    s = new h3d.prim.Capsule@6049(1, 1, 16, axis);
    axisCache.allowReinterpret(reg22, s);
    return s;
  }
}

class h3d.prim.Capsule extends h3d.prim.Polygon {
  var ray: Float;
  var length: Float;
  var segs: Int;

  static function __constructor__(ray: h3d.prim.Capsule, length: other, segs: other, axis: other, _: other) {
    ray = if (ray == null) {
      1;
    } else {
      ray;
    };
    length = if (length == null) {
      1;
    } else {
      length;
    };
    segs = if (segs == null) {
      8;
    } else {
      segs;
    };
    axis = if (axis == null) {
      0;
    } else {
      axis;
    };
    this.ray = ray;
    this.length = length;
    this.segs = segs;
    var dp = $Math.PI / segs;
    // alloc_array@333
    // <none>@334
    var pts = <none>(alloc_array([missing expr], 0));
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    if (0 > 0) {
      if (0 > idx.length) {
        if (idx.length <= 0 - 1) {
          // __expand@264
          idx.__expand(0 - 1);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.normals = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = ray;
    // closure capture
    <construct0>().1 = segs;
    // closure capture
    <construct0>().2 = axis;
    // closure capture
    <construct0>().3 = dp;
    // closure capture
    <construct0>().4 = pts;
    // closure capture
    <construct0>().5 = idx;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@30425
    var halfSphere = (offset: other, offsetPhi: Float, _: Float) -> {
      var indexOffset = offset.4.length;
      while (offset.1 + 1 > 0) {
        var y = 0;
        y++;
        var t = y / offset.1 * $Math.PI;
        // math_sin@16701
        var st = math_sin(t);
        // math_cos@16700
        var pz = math_cos(t);
        var p = reg2;
        var x = 0;
        while (offset.1 + 1 > x) {
          x++;
          // math_cos@16700
          var px = st * math_cos(p);
          // math_sin@16701
          var py = st * math_sin(p);
          switch (offset.2) {
            case 0:
            case 1:
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
            case 2:
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
              new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
          }
          // push@64
          switch (offset.2) {
            case 0:
            case 1:
              new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).x;
              new h3d.VectorImpl@664(px, py, pz).z = new h3d.VectorImpl@664(px, py, pz).z;
              new h3d.VectorImpl@664(px, py, pz).x = -new h3d.VectorImpl@664(px, py, pz).y;
            case 2:
              new h3d.VectorImpl@664(px, py, pz).z = -new h3d.VectorImpl@664(px, py, pz).x;
              new h3d.VectorImpl@664(px, py, pz).x = new h3d.VectorImpl@664(px, py, pz).z;
              new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).y;
          }
          // push@64
          p = p + offset.3;
        }
      }
      while (offset.1 > 0) {
        y = 0;
        y++;
        while (offset.1 > 0) {
          x = 0;
          x++;
          var v1 = x + 1 + y * offset.1 + 1 + indexOffset;
          var v2 = x + y * offset.1 + 1 + indexOffset;
          var v3 = x + y + 1 * offset.1 + 1 + indexOffset;
          var v4 = x + 1 + y + 1 * offset.1 + 1 + indexOffset;
          if (y != 0) {
            // push@234
            // push@234
            // push@234
          }
          if (y != offset.1 - 1) {
            // push@234
            // push@234
            // push@234
          }
        }
      }
    };
    // closure capture
    <construct0>().0 = ray;
    // closure capture
    <construct0>().1 = length;
    // closure capture
    <construct0>().2 = segs;
    // closure capture
    <construct0>().3 = axis;
    // closure capture
    <construct0>().4 = pts;
    // closure capture
    <construct0>().5 = idx;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@30426
    var cylinder = (_: other) -> {
      var indexOffset = reg0.4.length;
      while (reg0.2 * 2 + 1 > 0) {
        var y = 0;
        y++;
        var t = y / reg0.2 * $Math.PI;
        // math_sin@16701
        var st = math_sin(t);
        // math_cos@16700
        var pz = math_cos(t);
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
          case 2:
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
          case 2:
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
            new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).x;
            new h3d.VectorImpl@664(0, st, pz).z = new h3d.VectorImpl@664(0, st, pz).z;
            new h3d.VectorImpl@664(0, st, pz).x = -new h3d.VectorImpl@664(0, st, pz).y;
          case 2:
            new h3d.VectorImpl@664(0, st, pz).z = -new h3d.VectorImpl@664(0, st, pz).x;
            new h3d.VectorImpl@664(0, st, pz).x = new h3d.VectorImpl@664(0, st, pz).z;
            new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).y;
        }
        // push@64
        switch (reg0.3) {
          case 0:
          case 1:
            new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).x;
            new h3d.VectorImpl@664(0, reg34, reg35).z = new h3d.VectorImpl@664(0, reg34, reg35).z;
            new h3d.VectorImpl@664(0, reg34, reg35).x = -new h3d.VectorImpl@664(0, reg34, reg35).y;
          case 2:
            new h3d.VectorImpl@664(0, reg34, reg35).z = -new h3d.VectorImpl@664(0, reg34, reg35).x;
            new h3d.VectorImpl@664(0, reg34, reg35).x = new h3d.VectorImpl@664(0, reg34, reg35).z;
            new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).y;
        }
        // push@64
      }
      while (reg0.2 * 2 > 0) {
        var x = 0;
        x++;
        var v0 = x * 2 + indexOffset;
        var v1 = x * 2 + 1 + indexOffset;
        var v2 = x * 2 + 2 + indexOffset;
        var v3 = x * 2 + 3 + indexOffset;
        // push@234
        // push@234
        // push@234
        // push@234
        // push@234
        // push@234
      }
    };
    halfSphere(-length * 0.5, $Math.PI * 0.5);
    halfSphere(length * 0.5, -$Math.PI * 0.5);
    cylinder();
    // __constructor__@9357
    __constructor__(this, pts, idx);
  }

  static function defaultUnitCapsule(axis: other): h3d.prim.Capsule {
    axis = if (axis == null) {
      0;
    } else {
      axis;
    };
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var axisCache = engine.resCache.get(h3d.prim.$Capsule);
    if (axisCache == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      axisCache = alloc(<none>(alloc_array([missing expr], 0)), true);
      // set@2567
      engine.resCache.set(h3d.prim.$Capsule, axisCache);
    }
    var s = axisCache.array(axis);
    if (s != null) {
      return s;
    }
    s = new h3d.prim.Capsule@6049(1, 1, 16, axis);
    axisCache.allowReinterpret(reg22, s);
    return s;
  }

  function getCollider(): h3d.col.Collider {
    return new h3d.col.Sphere@953(this.translatedX, this.translatedY, this.translatedZ, this.ray * this.scaled);
  }

  function addNormals() {}
}

static function <none>(offset: other, offsetPhi: Float, _: Float) {
  var indexOffset = offset.4.length;
  while (offset.1 + 1 > 0) {
    var y = 0;
    y++;
    var t = y / offset.1 * $Math.PI;
    // math_sin@16701
    var st = math_sin(t);
    // math_cos@16700
    var pz = math_cos(t);
    var p = reg2;
    var x = 0;
    while (offset.1 + 1 > x) {
      x++;
      // math_cos@16700
      var px = st * math_cos(p);
      // math_sin@16701
      var py = st * math_sin(p);
      switch (offset.2) {
        case 0:
        case 1:
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
        case 2:
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z = -new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x;
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).x = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).z;
          new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y = new h3d.VectorImpl@664(px * offset.0 + offsetPhi, py * offset.0, pz * offset.0).y;
      }
      // push@64
      switch (offset.2) {
        case 0:
        case 1:
          new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).x;
          new h3d.VectorImpl@664(px, py, pz).z = new h3d.VectorImpl@664(px, py, pz).z;
          new h3d.VectorImpl@664(px, py, pz).x = -new h3d.VectorImpl@664(px, py, pz).y;
        case 2:
          new h3d.VectorImpl@664(px, py, pz).z = -new h3d.VectorImpl@664(px, py, pz).x;
          new h3d.VectorImpl@664(px, py, pz).x = new h3d.VectorImpl@664(px, py, pz).z;
          new h3d.VectorImpl@664(px, py, pz).y = new h3d.VectorImpl@664(px, py, pz).y;
      }
      // push@64
      p = p + offset.3;
    }
  }
  while (offset.1 > 0) {
    y = 0;
    y++;
    while (offset.1 > 0) {
      x = 0;
      x++;
      var v1 = x + 1 + y * offset.1 + 1 + indexOffset;
      var v2 = x + y * offset.1 + 1 + indexOffset;
      var v3 = x + y + 1 * offset.1 + 1 + indexOffset;
      var v4 = x + 1 + y + 1 * offset.1 + 1 + indexOffset;
      if (y != 0) {
        // push@234
        // push@234
        // push@234
      }
      if (y != offset.1 - 1) {
        // push@234
        // push@234
        // push@234
      }
    }
  }
}

static function <none>(_: other) {
  var indexOffset = reg0.4.length;
  while (reg0.2 * 2 + 1 > 0) {
    var y = 0;
    y++;
    var t = y / reg0.2 * $Math.PI;
    // math_sin@16701
    var st = math_sin(t);
    // math_cos@16700
    var pz = math_cos(t);
    switch (reg0.3) {
      case 0:
      case 1:
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
      case 2:
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
        new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(-reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
    }
    // push@64
    switch (reg0.3) {
      case 0:
      case 1:
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
      case 2:
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z = -new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x;
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).x = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).z;
        new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y = new h3d.VectorImpl@664(reg0.1 * 0.5, st * reg0.0, pz * reg0.0).y;
    }
    // push@64
    switch (reg0.3) {
      case 0:
      case 1:
        new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).x;
        new h3d.VectorImpl@664(0, st, pz).z = new h3d.VectorImpl@664(0, st, pz).z;
        new h3d.VectorImpl@664(0, st, pz).x = -new h3d.VectorImpl@664(0, st, pz).y;
      case 2:
        new h3d.VectorImpl@664(0, st, pz).z = -new h3d.VectorImpl@664(0, st, pz).x;
        new h3d.VectorImpl@664(0, st, pz).x = new h3d.VectorImpl@664(0, st, pz).z;
        new h3d.VectorImpl@664(0, st, pz).y = new h3d.VectorImpl@664(0, st, pz).y;
    }
    // push@64
    switch (reg0.3) {
      case 0:
      case 1:
        new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).x;
        new h3d.VectorImpl@664(0, reg34, reg35).z = new h3d.VectorImpl@664(0, reg34, reg35).z;
        new h3d.VectorImpl@664(0, reg34, reg35).x = -new h3d.VectorImpl@664(0, reg34, reg35).y;
      case 2:
        new h3d.VectorImpl@664(0, reg34, reg35).z = -new h3d.VectorImpl@664(0, reg34, reg35).x;
        new h3d.VectorImpl@664(0, reg34, reg35).x = new h3d.VectorImpl@664(0, reg34, reg35).z;
        new h3d.VectorImpl@664(0, reg34, reg35).y = new h3d.VectorImpl@664(0, reg34, reg35).y;
    }
    // push@64
  }
  while (reg0.2 * 2 > 0) {
    var x = 0;
    x++;
    var v0 = x * 2 + indexOffset;
    var v1 = x * 2 + 1 + indexOffset;
    var v2 = x * 2 + 2 + indexOffset;
    var v3 = x * 2 + 3 + indexOffset;
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
    // push@234
  }
}

