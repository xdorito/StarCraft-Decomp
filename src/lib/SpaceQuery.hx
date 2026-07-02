// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.SpaceQuery {
  var all: hl.types.ArrayObj;

  static function __constructor__(_: lib.SpaceQuery) {
    // alloc_array@333
    // <none>@334
    this.all = <none>(alloc_array([missing expr], 0));
  }

  function add(bounds: ent.Entity, rotZ: h3d.col.Bounds, _: other) {
    rotZ = if (rotZ == null) {
      0;
    } else {
      rotZ;
    };
    // push@64
  }

  function remove(_: ent.Entity): Bool {
    while (this.all.length > 0) {
      if (this.all.length <= 0) {
        var o = null;
      }
      o = this.all.array[0];
      0++;
      if (o.ent == ent) {
        // remove@74
        return true;
      }
    }
    return false;
  }

  function update() {}

  function clear() {
    // alloc_array@333
    // <none>@334
    this.all = <none>(alloc_array([missing expr], 0));
  }

  function getAll(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.all.length > 0) {
      if (this.all.length <= 0) {
      }
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getClosest(filter: h3d.VectorImpl, maxDist: Function, _: other): ent.Entity {
    var minD = if (maxDist != null) {
      maxDist;
    } else {
      1000000000;
    };
    var minE = null;
    minD = minD * minD;
    while (this.all.length > 0) {
      if (this.all.length <= 0) {
        var o = null;
      }
      o = this.all.array[0];
      0++;
      var pt2.x = pt.x;
      var pt2.y = pt.y;
      var pt2.z = pt.z;
      pt2.x = pt2.x - o.ent.x;
      pt2.y = pt2.y - o.ent.y;
      pt2.z = pt2.z - o.ent.z;
      var maxD = pt.x * pt.x + pt.y * pt.y + pt.z * pt.z - o.ray;
      continue;
      if (o.rotZ != 0) {
        // math_cos@16700
        var cos = math_cos(-o.rotZ);
        // math_sin@16701
        var sin = math_sin(-o.rotZ);
        var xr = cos * pt2.x - sin * pt2.y;
        var yr = sin * pt2.x + cos * pt2.y;
        pt2.x = xr;
        pt2.y = yr;
      }
      var b = o.bounds;
      var xd = b.xMin - pt2.x;
      xd = pt2.x - b.xMax;
      xd = 0;
      var yd = b.yMin - pt2.y;
      yd = pt2.y - b.yMax;
      yd = 0;
      var zd = b.zMin - pt2.z;
      zd = pt2.z - b.zMax;
      zd = 0;
      var dist2 = xd * xd + yd * yd + zd * zd;
      if (filter != null) {
      }
      if (filter(o.ent)) {
        minD = dist2;
        minE = o.ent;
      }
    }
    return minE;
  }
}

class lib._SpaceQuery.$SpaceQueryObject extends hl.Class {

  dynamic function __constructor__(bounds: ent.Entity, rotZ: h3d.col.Bounds, _: Float) {
    this.ent = ent;
    this.bounds = bounds;
    this.rotZ = rotZ;
    this.ray = -bounds.xMin;
  }
}

class lib.$SpaceQuery extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.all = <none>(alloc_array([missing expr], 0));
  }
}

