// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$OptimizedCollider extends hl.Class {

  dynamic function __constructor__(b: h3d.col.Collider, _: h3d.col.Collider) {
    this.a = a;
    this.b = b;
  }
}

class h3d.col.$GroupCollider extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.colliders = colliders;
  }
}

class h3d.col.OptimizedCollider extends h3d.col.Collider {
  var a: h3d.col.Collider;
  var b: h3d.col.Collider;
  var checkInside: Bool;

  static function __constructor__(a: h3d.col.OptimizedCollider, b: h3d.col.Collider, _: h3d.col.Collider) {
    this.a = a;
    this.b = b;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    if (!this.checkInside) {
      return -1;
    }
    if (!this.a.<field1>(new h3d.VectorImpl@664(r.px + 0 * r.lx, r.py + 0 * r.ly, r.pz + 0 * r.lz))) {
      return -1;
    }
    return this.b.<field0>(r, bestMatch);
  }

  function contains(_: h3d.VectorImpl): Bool {
    if (this.a.<field1>(p)) {
    }
    if (this.b.<field1>(p)) {
    }
    return false;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (this.a.<field2>(f, m)) {
    }
    if (this.b.<field2>(f, m)) {
    }
    return false;
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    if (this.a.<field3>(s)) {
    }
    if (this.b.<field3>(s)) {
    }
    return false;
  }

  function dimension(): Float {
    // max@394
    return max(this.a.<field4>(), this.b.<field4>());
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    return this.b.<field5>(p);
  }

  function makeDebugObj(): h3d.scene.Object {
    var bobj = this.b.<field6>();
    var aobj = this.a.<field6>();
    if (aobj == null) {
      if (bobj == null) {
        return null;
      }
    }
    var ret = new h3d.scene.Object@653(null);
    if (aobj != null) {
      // addChild@3909
      ret.addChild(aobj);
    }
    if (bobj != null) {
      // addChild@3909
      ret.addChild(bobj);
    }
    return ret;
  }
}

class h3d.col.GroupCollider extends h3d.col.Collider {
  var colliders: hl.types.ArrayObj;

  static function __constructor__(colliders: h3d.col.GroupCollider, _: hl.types.ArrayObj) {
    this.colliders = colliders;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var best = -1;
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      var d = c.<field0>(r, bestMatch);
      if (!bestMatch) {
        return d;
      }
      if (0 <= best) {
      }
      best = d;
    }
    return best;
  }

  function contains(_: h3d.VectorImpl): Bool {
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      if (c.<field1>(p)) {
        return true;
      }
    }
    return false;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      if (c.<field2>(f, m)) {
        return true;
      }
    }
    return false;
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      if (c.<field3>(s)) {
        return true;
      }
    }
    return false;
  }

  function dimension(): Float {
    var d = $Math.NEGATIVE_INFINITY;
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      // max@394
      d = max(d, c.<field4>());
    }
    return d;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var result = null;
    var lengthSq = $Math.POSITIVE_INFINITY;
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      var closest = c.<field5>(p);
      var lSq = p.x - closest.x * p.x - closest.x + p.y - closest.y * p.y - closest.y + p.z - closest.z * p.z - closest.z;
      result = closest;
      lengthSq = lSq;
    }
    return result;
  }

  function makeDebugObj(): h3d.scene.Object {
    var ret = null;
    while (this.colliders.length > 0) {
      if (this.colliders.length <= 0) {
        var c = null;
      }
      c = this.colliders.array[0];
      0++;
      var toAdd = c.<field6>();
      if (toAdd == null) {
        continue;
      }
      if (ret == null) {
        ret = new h3d.scene.Object@653(null);
      }
      // addChild@3909
      ret.addChild(toAdd);
    }
    return ret;
  }
}

