// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$SplinePoint extends hl.Class {
  var DEFAULT_TAN_LENGTH: Float;

  dynamic function __constructor__(up: h3d.VectorImpl, tangentIn: h3d.VectorImpl, tangentOut: h3d.VectorImpl, _: h3d.VectorImpl) {
    this.t = 0;
    this.length = 0;
    if (pos == null) {
    }
    this.pos = new h3d.VectorImpl@664(pos.x, pos.y, pos.z);
    if (up == null) {
    }
    this.up = new h3d.VectorImpl@664(up.x, up.y, up.z);
    if (tangentIn == null) {
    }
    this.tangentIn = new h3d.VectorImpl@664(tangentIn.x, tangentIn.y, tangentIn.z);
    if (tangentOut == null) {
    }
    this.tangentOut = new h3d.VectorImpl@664(tangentOut.x, tangentOut.y, tangentOut.z);
  }
}

class hrt.prefab.l3d.$SplineObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.l3d.$HandleType extends hl.Enum {
  var Point: other;

  dynamic function TangentOut(): other {
    return TangentOut(reg0);
  }

  dynamic function TangentIn(): other {
    return TangentIn(reg0);
  }
}

class hrt.prefab.l3d.SplinePoint {
  var pos: h3d.VectorImpl;
  var up: h3d.VectorImpl;
  var tangentIn: h3d.VectorImpl;
  var tangentOut: h3d.VectorImpl;
  var length: Float;
  var t: Float;
  var realPointIndex: Float;
  static var DEFAULT_TAN_LENGTH: Float;

  static function __constructor__(pos: hrt.prefab.l3d.SplinePoint, up: h3d.VectorImpl, tangentIn: h3d.VectorImpl, tangentOut: h3d.VectorImpl, _: h3d.VectorImpl) {
    this.t = 0;
    this.length = 0;
    if (pos == null) {
    }
    this.pos = new h3d.VectorImpl@664(pos.x, pos.y, pos.z);
    if (up == null) {
    }
    this.up = new h3d.VectorImpl@664(up.x, up.y, up.z);
    if (tangentIn == null) {
    }
    this.tangentIn = new h3d.VectorImpl@664(tangentIn.x, tangentIn.y, tangentIn.z);
    if (tangentOut == null) {
    }
    this.tangentOut = new h3d.VectorImpl@664(tangentOut.x, tangentOut.y, tangentOut.z);
  }

  function save(): Dynamic {
    var obj = new dynobj@10325();
    obj["x"] = this.pos.x;
    obj["y"] = this.pos.y;
    obj["z"] = this.pos.z;
    obj["upX"] = this.up.x;
    obj["upY"] = this.up.y;
    obj["upZ"] = this.up.z;
    obj["tIn"] = this.tangentIn;
    obj["tOut"] = this.tangentOut;
    obj["t"] = this.t;
    obj["length"] = this.length;
    return obj;
  }

  function load(_: Dynamic) {
    // check@14
    var splinePoint = if (hrt.prefab.l3d.$SplinePoint.check(obj)) {
      obj;
    } else {
      null;
    };
    if (splinePoint != null) {
      this.pos.x = splinePoint.pos.x;
      this.pos.y = splinePoint.pos.y;
      this.pos.z = splinePoint.pos.z;
      this.up.x = splinePoint.up.x;
      this.up.y = splinePoint.up.y;
      this.up.z = splinePoint.up.z;
      this.tangentIn.x = splinePoint.tangentIn.x;
      this.tangentIn.y = splinePoint.tangentIn.y;
      this.tangentIn.z = splinePoint.tangentIn.z;
      this.tangentOut.x = splinePoint.tangentOut.x;
      this.tangentOut.y = splinePoint.tangentOut.y;
      this.tangentOut.z = splinePoint.tangentOut.z;
      this.t = splinePoint.t;
      this.length = splinePoint.length;
      return;
    }
    this.pos = new h3d.VectorImpl@664(obj["x"], obj["y"], obj["z"]);
    this.up = new h3d.VectorImpl@664(obj["upX"], obj["upY"], obj["upZ"]);
    this.tangentIn = new h3d.VectorImpl@664(obj["tIn"]["x"], obj["tIn"]["y"], obj["tIn"]["z"]);
    this.tangentOut = new h3d.VectorImpl@664(obj["tOut"]["x"], obj["tOut"]["y"], obj["tOut"]["z"]);
    this.t = obj["t"];
    this.length = obj["length"];
  }

  function loadOther(_: hrt.prefab.l3d.SplinePoint) {
    this.pos.x = other.pos.x;
    this.pos.y = other.pos.y;
    this.pos.z = other.pos.z;
    this.up.x = other.up.x;
    this.up.y = other.up.y;
    this.up.z = other.up.z;
    this.tangentIn.x = other.tangentIn.x;
    this.tangentIn.y = other.tangentIn.y;
    this.tangentIn.z = other.tangentIn.z;
    this.tangentOut.x = other.tangentOut.x;
    this.tangentOut.y = other.tangentOut.y;
    this.tangentOut.z = other.tangentOut.z;
    this.t = other.t;
    this.length = other.length;
  }
}

// <failed to decompile class hrt.prefab.l3d.Spline>

class hrt.prefab.l3d.SplineObject extends h3d.scene.Object {
  var spline: hrt.prefab.l3d.Spline;

  static function __constructor__(parent: hrt.prefab.l3d.SplineObject, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function calcAbsPos() {
    // calcAbsPos@3930
    this.calcAbsPos();
    this.spline.samples = null;
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(center: h3d.VectorImpl, radius: Float, t: Float): h3d.VectorImpl {
  var angle = t * 2 * 3.141592653589793;
  // math_sin@16701
  var x = math_sin(angle) * radius;
  // math_cos@16700
  var y = math_cos(angle) * radius;
  hrt.prefab.l3d.$Spline.tmpPoint.x = center.x + x;
  hrt.prefab.l3d.$Spline.tmpPoint.y = center.y + y;
  hrt.prefab.l3d.$Spline.tmpPoint.z = center.z;
  return hrt.prefab.l3d.$Spline.tmpPoint;
}

static function <none>(center: other, radius: h3d.VectorImpl, g: Float, rot: h3d.scene.Graphics, _: Int) {
  while (center.0 > 0) {
    var idx = 0;
    idx++;
    var pos = center.1(radius, g, 1 / center.0 - 1 * idx);
    switch (reg4) {
      case 1:
        var tmp = pos.x;
        pos.x = pos.y;
        pos.y = -pos.z;
        pos.z = tmp;
      case 2:
        tmp = pos.z;
        pos.z = -pos.y;
        pos.y = pos.x;
        pos.x = tmp;
    }
    if (idx == 0) {
      // moveTo@4451
      rot.moveTo(pos.x, pos.y, pos.z);
    }
    // lineTo@4453
    rot.lineTo(pos.x, pos.y, pos.z);
  }
}

static function <none>(pos: hrt.prefab.l3d.Spline, type: h3d.VectorImpl, _: other): h3d.scene.Graphics {
  var g = null;
  if (pos.handles == null) {
  } else {
    if (pos.handles. == null) {
      pos.handles. = pos.handles;
    }
  }
  while (reg7.keys().hasNext()) {
    var handle = reg7.keys().next();
    var obj = pos.handles.get(handle);
    if (type == obj.pos) {
      g = handle;
    }
  }
  if (g == null) {
    g = new h3d.scene.Graphics@2284(pos.local3d);
    // lineStyle@4447
    g.lineStyle(pos.lineThickness, pos.lineColor, null);
    g.name = "handle";
    // setPassName@3465
    g.material.passes.setPassName("overlay");
    if (pos.overlayGizmos) {
    }
    // depth@3468
    g.material.passes.depth(false, [unknown enum variant], null);
    if (g.flags && 2048 != 0) {
    }
    if (false != false) {
      if (true) {
        g.flags = g.flags || 1;
      } else {
        g.flags = g.flags && 1 ^ -1;
      }
      if (true) {
        if (g.flags && 131072 != 0) {
          g.flags = g.flags || 262144;
        }
      }
    }
    g.flags = g.flags && 2048 ^ -1;
    // set@2567
    pos.handles.set(g, {pos: type, type: reg2});
  }
  // clear@4446
  g.clear();
  return g;
}

static function <none>(_: hrt.prefab.l3d.Spline): h3d.scene.Graphics {
  var g = new h3d.scene.Graphics@2284(reg0.local3d);
  // lineStyle@4447
  g.lineStyle(reg0.lineThickness, reg0.lineColor, null);
  g.name = "orphan_handle";
  // setPassName@3465
  g.material.passes.setPassName("overlay");
  if (reg0.overlayGizmos) {
  }
  // depth@3468
  g.material.passes.depth(false, [unknown enum variant], null);
  if (g.flags && 2048 != 0) {
  }
  if (false != false) {
    if (true) {
      g.flags = g.flags || 1;
    } else {
      g.flags = g.flags && 1 ^ -1;
    }
    if (true) {
      if (g.flags && 131072 != 0) {
        g.flags = g.flags || 262144;
      }
    }
  }
  g.flags = g.flags && 2048 ^ -1;
  // push@64
  return g;
}

static function <none>(pos: other, tangent: h3d.VectorImpl, graphics: h3d.VectorImpl, _: h3d.scene.Graphics) {
  var g = pos.2();
  // lineStyle@4447
  g.lineStyle(pos.1.tangentThickness, pos.1.tangentColor, null);
  // moveTo@4451
  g.moveTo(0, 0, 0);
  var tPos.x = graphics.x * pos.1.factorTanLengthEdition;
  var tPos.y = graphics.y * pos.1.factorTanLengthEdition;
  var tPos.z = graphics.z * pos.1.factorTanLengthEdition;
  // lineTo@4453
  g.lineTo(tPos.x, tPos.y, tPos.z);
  if (g.x != tangent.x) {
    if (true) {
      g.flags = g.flags || 1;
    } else {
      g.flags = g.flags && 1 ^ -1;
    }
    if (true) {
      if (g.flags && 131072 != 0) {
        g.flags = g.flags || 262144;
      }
    }
  }
  g.x = tangent.x;
  if (g.y != tangent.y) {
    if (true) {
      g.flags = g.flags || 1;
    } else {
      g.flags = g.flags && 1 ^ -1;
    }
    if (true) {
      if (g.flags && 131072 != 0) {
        g.flags = g.flags || 262144;
      }
    }
  }
  g.y = tangent.y;
  if (g.z != tangent.z) {
    if (true) {
      g.flags = g.flags || 1;
    } else {
      g.flags = g.flags && 1 ^ -1;
    }
    if (true) {
      if (g.flags && 131072 != 0) {
        g.flags = g.flags || 262144;
      }
    }
  }
  g.z = tangent.z;
  // lineStyle@4447
  reg3.lineStyle(1, pos.1.pointColor, null);
  pos.0(new h3d.VectorImpl@664(0, 0, 0), 0.5, reg3, 0);
  pos.0(new h3d.VectorImpl@664(0, 0, 0), 0.5, reg3, 1);
  pos.0(new h3d.VectorImpl@664(0, 0, 0), 0.5, reg3, 2);
  var abs.x = tangent.x + tPos.x;
  var abs.y = tangent.y + tPos.y;
  var abs.z = tangent.z + tPos.z;
  if (reg3.x != abs.x) {
    if (true) {
      reg3.flags = reg3.flags || 1;
    } else {
      reg3.flags = reg3.flags && 1 ^ -1;
    }
    if (true) {
      if (reg3.flags && 131072 != 0) {
        reg3.flags = reg3.flags || 262144;
      }
    }
  }
  reg3.x = abs.x;
  if (reg3.y != abs.y) {
    if (true) {
      reg3.flags = reg3.flags || 1;
    } else {
      reg3.flags = reg3.flags && 1 ^ -1;
    }
    if (true) {
      if (reg3.flags && 131072 != 0) {
        reg3.flags = reg3.flags || 262144;
      }
    }
  }
  reg3.y = abs.y;
  if (reg3.z != abs.z) {
    if (true) {
      reg3.flags = reg3.flags || 1;
    } else {
      reg3.flags = reg3.flags && 1 ^ -1;
    }
    if (true) {
      if (reg3.flags && 131072 != 0) {
        reg3.flags = reg3.flags || 262144;
      }
    }
  }
  reg3.z = abs.z;
}

static function <none>(p1: h3d.VectorImpl, p2: h3d.VectorImpl): h3d.col.OrientedBounds {
  var col = new h3d.col.OrientedBounds@3464();
  var direction = new h3d.VectorImpl@664(p2.x - p1.x, p2.y - p1.y, p2.z - p1.z);
  var q = new h3d.Quat@656(null, null, null, null);
  q = new h3d.Quat@656(direction, null);
  var m = new h3d.MatrixImpl@649();
  // math_sqrt@15808
  // initScale@4154
  m.initScale(math_sqrt(direction.x * direction.x + direction.y * direction.y + direction.z * direction.z) + 0.5, 1, 1);
  // toMatrix@4363
  m = new h3d.MatrixImpl@649();
  // multiply@4170
  m.multiply(m, q.toMatrix(null));
  m._41 = p1.x + direction.x * 0.5;
  m._42 = p1.y + direction.y * 0.5;
  m._43 = p1.z + direction.z * 0.5;
  // setMatrix@16951
  col.setMatrix(m);
  return col;
}

