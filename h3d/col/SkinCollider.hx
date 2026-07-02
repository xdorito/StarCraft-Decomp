// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$SkinCollider extends hl.Class {

  dynamic function __constructor__(col: h3d.scene.Skin, _: h3d.col.PolygonBuffer) {
    this.lastBoundsFrame = -1;
    this.lastFrame = -1;
    this.obj = obj;
    this.col = col;
    this.transform = new h3d.col.PolygonBuffer@1923();
    // copy@214
    // setData@12115
    setData(this.transform, col.buffer.copy(), col.indexes, col.startIndex, col.triCount, null);
    this.currentBounds = new h3d.col.Bounds@672();
  }
}

class h3d.col.$SkinColliderDebugObj extends hl.Class {

  dynamic function __constructor__(_: h3d.col.SkinCollider) {
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, null);
    this.col = col;
    this.skin = col.obj;
    this.box = new h3d.scene.Box@2287(16777215, col.currentBounds, null, null);
    if (this.flags && 2048 != 0) {
    }
    if (true != false) {
      if (true) {
      }
      if (true) {
        if (this.flags && 131072 != 0) {
        }
      }
    }
  }
}

class h3d.col.SkinCollider extends h3d.col.Collider {
  var obj: h3d.scene.Skin;
  var col: h3d.col.PolygonBuffer;
  var currentBounds: h3d.col.Bounds;
  var transform: h3d.col.PolygonBuffer;
  var lastFrame: Int;
  var lastBoundsFrame: Int;

  static function __constructor__(obj: h3d.col.SkinCollider, col: h3d.scene.Skin, _: h3d.col.PolygonBuffer) {
    this.lastBoundsFrame = -1;
    this.lastFrame = -1;
    this.obj = obj;
    this.col = col;
    this.transform = new h3d.col.PolygonBuffer@1923();
    // copy@214
    // setData@12115
    setData(this.transform, col.buffer.copy(), col.indexes, col.startIndex, col.triCount, null);
    this.currentBounds = new h3d.col.Bounds@672();
  }

  function contains(_: h3d.VectorImpl): Bool {
    // checkBounds@29817
    this.checkBounds();
    if (this.currentBounds.zMax <= p.z) {
      return false;
    }
    // applyTransform@29818
    this.applyTransform();
    // contains@12118
    return this.transform.contains(p);
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    // checkBounds@29817
    this.checkBounds();
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // hasBounds@4209
    if (!p.hasBounds(this.currentBounds)) {
      return false;
    }
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // applyTransform@29818
    this.applyTransform();
    // inFrustum@12119
    return this.transform.inFrustum(p, null);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // checkBounds@29817
    this.checkBounds();
    if (s.r * s.r <= this.currentBounds.xMin - s.x * this.currentBounds.xMin - s.x + this.currentBounds.yMin - s.y * this.currentBounds.yMin - s.y + this.currentBounds.zMin - s.z * this.currentBounds.zMin - s.z) {
      return false;
    }
    // applyTransform@29818
    this.applyTransform();
    // thrown@23
    throw thrown("Not implemented")
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    // checkBounds@29817
    this.checkBounds();
    // rayIntersection@4242
    return -1;
    // applyTransform@29818
    this.applyTransform();
    // rayIntersection@12125
    return this.transform.rayIntersection(r, bestMatch);
  }

  function dimension(): Float {
    return this.currentBounds.yMax - this.currentBounds.yMin;
    return this.currentBounds.xMax - this.currentBounds.xMin;
  }

  function checkBounds() {
    if (!this.obj.jointsUpdated) {
      if (this.lastBoundsFrame == this.obj.lastFrame) {
        return;
      }
    }
    this.lastBoundsFrame = this.obj.lastFrame;
    this.obj.inheritLod();
    this.currentBounds.xMin = 100000000000000000000;
    this.currentBounds.xMax = -100000000000000000000;
    this.currentBounds.yMin = 100000000000000000000;
    this.currentBounds.yMax = -100000000000000000000;
    this.currentBounds.zMin = 100000000000000000000;
    this.currentBounds.zMax = -100000000000000000000;
    // addBoundsRec@4423
    this.obj.addBoundsRec(this.currentBounds, null);
  }

  function applyTransform() {
    if (!this.obj.jointsUpdated) {
      if (this.lastFrame == this.obj.lastFrame) {
        return;
      }
    }
    this.lastFrame = this.obj.lastFrame;
    this.obj.inheritLod();
    var j = 0;
    var v = 0;
    var nbones = this.obj.skinData.bonesPerVertex;
    var i = 0;
    while (this.obj.skinData.vertexCount > i) {
      i++;
      var px = 0;
      var py = 0;
      var pz = 0;
      if (this.col.buffer.length <= v) {
      }
      var _this.x = this.col.buffer.bytes[v << 2];
      if (this.col.buffer.length <= v + 1) {
      }
      var _this.y = this.col.buffer.bytes[v + 1 << 2];
      if (this.col.buffer.length <= v + 2) {
      }
      var _this.z = this.col.buffer.bytes[v + 2 << 2];
      var k = 0;
      while (nbones > k) {
        k++;
        if (this.obj.skinData.vertexWeights.length <= j) {
          var w = 0;
        }
        w = this.obj.skinData.vertexWeights.bytes[j << 3];
        if (w == 0) {
          j++;
          continue;
        }
        reg23++;
        if (this.obj.skinData.vertexJoints.length <= j) {
          var bid = 0;
        }
        bid = this.obj.skinData.vertexJoints.bytes[bid << 2];
        if (this.obj.currentPalette.length <= bid) {
        }
        var p2.x = _this.x * this.obj.currentPalette.array[bid]._11 + _this.y * this.obj.currentPalette.array[bid]._21 + _this.z * this.obj.currentPalette.array[bid]._31 + this.obj.currentPalette.array[bid]._41;
        var p2.y = _this.x * this.obj.currentPalette.array[bid]._12 + _this.y * this.obj.currentPalette.array[bid]._22 + _this.z * this.obj.currentPalette.array[bid]._32 + this.obj.currentPalette.array[bid]._42;
        var p2.z = _this.x * this.obj.currentPalette.array[bid]._13 + _this.y * this.obj.currentPalette.array[bid]._23 + _this.z * this.obj.currentPalette.array[bid]._33 + this.obj.currentPalette.array[bid]._43;
        px = px + p2.x * w;
        py = py + p2.y * w;
        pz = pz + p2.z * w;
      }
      reg11++;
      if (this.transform.buffer.length <= v) {
        // __expand@230
        this.transform.buffer.__expand(v);
      }
      this.transform.buffer.bytes[v << 2] = px;
      reg11++;
      if (this.transform.buffer.length <= reg11) {
        // __expand@230
        this.transform.buffer.__expand(reg11);
      }
      this.transform.buffer.bytes[reg11 << 2] = py;
      reg11++;
      if (this.transform.buffer.length <= reg11) {
        // __expand@230
        this.transform.buffer.__expand(reg11);
      }
      this.transform.buffer.bytes[reg11 << 2] = pz;
    }
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // thrown@23
    throw thrown("Not implemented")
  }

  function makeDebugObj(): h3d.scene.Object {
    return new h3d.col.SkinColliderDebugObj@22532(this);
  }
}

class h3d.col.SkinColliderDebugObj extends h3d.scene.Object {
  var col: h3d.col.SkinCollider;
  var skin: h3d.scene.Skin;
  var box: h3d.scene.Box;
  var boxes: hl.types.ArrayObj;

  static function __constructor__(col: h3d.col.SkinColliderDebugObj, _: h3d.col.SkinCollider) {
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, null);
    this.col = col;
    this.skin = col.obj;
    this.box = new h3d.scene.Box@2287(16777215, col.currentBounds, null, null);
    if (this.flags && 2048 != 0) {
    }
    if (true != false) {
      if (true) {
      }
      if (true) {
        if (this.flags && 131072 != 0) {
        }
      }
    }
  }

  function createJoints() {
    // getSkinData@4429
    var joints = this.skin.getSkinData().allJoints;
    while (joints.length > 0) {
      if (joints.length <= 0) {
        var j = null;
      }
      j = joints.array[0];
      0++;
      new h3d.col.Bounds@672().xMin = -1;
      new h3d.col.Bounds@672().yMin = -1;
      new h3d.col.Bounds@672().zMin = -1;
      new h3d.col.Bounds@672().xMax = 1;
      new h3d.col.Bounds@672().yMax = 1;
      new h3d.col.Bounds@672().zMax = 1;
      var b = new h3d.scene.Box@2287(10526880, new h3d.col.Bounds@672(), null, this);
      if (j.offsets != null) {
        var pt.x = j.offsets.xMin;
        var pt.y = j.offsets.yMin;
        var pt.z = j.offsets.zMin;
        pt.x = j.offsets.xMax;
        pt.y = j.offsets.yMax;
        pt.z = j.offsets.zMax;
      }
    }
  }

  function updateJoints() {
    while (this.boxes.length > 0) {
      var i = 0;
      i++;
      if (this.skin.skinData.allJoints.length <= i) {
        var j = null;
      }
      j = this.skin.skinData.allJoints.array[i];
      if (this.boxes.length <= i) {
        var b = null;
      }
      b = this.boxes.array[i];
      if (j.offsets != null) {
        if (this.skin.currentPalette.length <= j.bindIndex) {
          var m = null;
        }
        m = this.skin.currentPalette.array[j.bindIndex];
        // setTransform@3945
        b.setTransform(m);
      }
      if (this.skin.jointsData.length <= j.index) {
      }
      var relPos = this.skin.jointsData.array[j.index].currentRelPos;
      if (relPos != null) {
        if (this.skin.jointsData.length <= j.index) {
        }
        // setTransform@3945
        b.setTransform(this.skin.jointsData.array[j.index].currentRelPos);
      }
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // checkBounds@29817
    this.col.checkBounds();
    // updateJoints@29822
    this.updateJoints();
  }
}

