// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.BlendSpace2D extends h3d.anim.Animation {
  var x: Float;
  var xSmooth: Float;
  var y: Float;
  var ySmooth: Float;
  var scaleSpeedOutsideOfBounds: Bool;
  var xSmoothed: Float;
  var xVelocity: Float;
  var ySmoothed: Float;
  var yVelocity: Float;
  var outsideSpeedScale: Float;
  var points: hl.types.ArrayObj;
  var triangles: hl.types.ArrayObj;
  var currentTriangle: Int;
  var weights: hl.types.ArrayBytes_Float;
  var animBlendLength: Float;
  var dirtyPos: Bool;
  var prevAnimEventBind: h3d.anim.Animation;
  var workQuat: h3d.Quat;
  var blendQuats: hl.types.ArrayObj;
  var defaultPoseQuat: h3d.Quat;
  static var tmpMatrix: h3d.MatrixImpl;

  static function simpleSpringDamper(x: Float, v: Float, xGoal: Float, halfLife: Float, dt: Float): other {
    var damping = 2.77258872224 / halfLife + 0.00001;
    var half_damping = damping / 2;
    var j0 = x - xGoal;
    var j1 = v + j0 * half_damping;
    var eydt = 1 / 1 + half_damping * dt + 0.48 * half_damping * dt * half_damping * dt + 0.235 * half_damping * dt * half_damping * dt * half_damping * dt;
    return {v: eydt * v - j1 * half_damping * dt, x: eydt * j0 + j1 * dt + xGoal};
  }

  static function fastNegexp(x: Float): Float {
    return 1 / 1 + x + 0.48 * x * x + 0.235 * x * x * x;
  }

  static function __constructor__(name: h3d.anim.BlendSpace2D, points: <none>, _: hl.types.ArrayObj) {
    this.defaultPoseQuat = new h3d.Quat@656(null, null, null, null);
    [missing expr][0] = new h3d.Quat@656(null, null, null, null);
    [missing expr][1] = new h3d.Quat@656(null, null, null, null);
    [missing expr][2] = new h3d.Quat@656(null, null, null, null);
    this.blendQuats = [missing expr];
    this.workQuat = new h3d.Quat@656(null, null, null, null);
    this.dirtyPos = true;
    this.animBlendLength = 1;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    this.weights = [missing expr];
    this.currentTriangle = -1;
    this.triangles = [missing expr];
    this.outsideSpeedScale = 1;
    this.yVelocity = 0;
    this.ySmoothed = 0;
    this.xVelocity = 0;
    this.xSmoothed = 0;
    this.scaleSpeedOutsideOfBounds = false;
    this.ySmooth = 0;
    this.y = 0;
    this.xSmooth = 0;
    this.x = 0;
    this.points = points;
  }

  static function halfLifeToDamping(halfLife: Float): Float {
    return 2.77258872224 / halfLife + 0.00001;
  }

  static function criticalSpringDamper(x: Float, v: Float, xGoal: Float, vGoal: Float, halfLife: Float, dt: Float): other {
    var damping = 2.77258872224 / halfLife + 0.00001;
    var c = xGoal + damping * vGoal / damping * damping / 4;
    var half_damping = damping / 2;
    var j0 = x - c;
    var j1 = v + j0 * half_damping;
    var eydt = 1 / 1 + half_damping * dt + 0.48 * half_damping * dt * half_damping * dt + 0.235 * half_damping * dt * half_damping * dt * half_damping * dt;
    return {v: eydt * v - j1 * half_damping * dt, x: eydt * j0 + j1 * dt + c};
  }

  function set_x(_: Float): Float {
    if (v != this.x) {
      this.currentTriangle = -1;
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (v != this.y) {
      this.currentTriangle = -1;
    }
    this.y = v;
    return v;
  }

  function resetSmooth() {
    this.xSmoothed = this.x;
    this.ySmoothed = this.y;
    this.xVelocity = 0;
    this.yVelocity = 0;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    // updateCurrentTriangle@10400
    this.updateCurrentTriangle();
    if (0 > this.currentTriangle) {
      return;
    }
    var triangle = if (this.triangles.length <= this.currentTriangle) {
      null;
    } else {
      triangle.array[this.currentTriangle];
    };
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var object = null;
      }
      object = this.objects.array[0];
      0++;
      while (triangle.length > 0) {
        if (triangle.length <= 0) {
          var _ = null;
        }
        _ = triangle.array[0];
        var i = 0;
        i++;
        if (object.matrices.length <= i) {
          // __expand@84
          object.matrices.__expand(i);
        }
        object.matrices.array[i] = object.defaultMatrix;
      }
      object.touchedThisFrame = false;
    }
    while (reg11.length > 0) {
      if (reg11.length <= 0) {
        var point = null;
      }
      point = reg11.array[0];
      reg5++;
      var ptIndex = 0;
      point.animation.isSync = false;
      point.animation.pause(true);
      while (point.objects.length > 0) {
        if (point.objects.length <= 0) {
          object = null;
        }
        object = point.objects.array[0];
        0++;
        if (object.targetSkin != null) {
          if (object.targetSkin.jointsData.length <= object.targetJoint) {
          }
        }
        if (object.targetObject != null) {
        }
        if (null != null) {
        }
        if (object.matrices.length <= ptIndex) {
        }
        if (object.matrices.length <= ptIndex) {
          // __expand@84
          object.matrices.__expand(ptIndex);
        }
        object.matrices.array[ptIndex] = object.matrices.array[ptIndex];
      }
    }
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        object = null;
      }
      object = this.objects.array[0];
      0++;
      var outMatrix = object.outMatrix;
      // identity@4147
      outMatrix.identity();
      var blendedRot.x = 0;
      var blendedRot.y = 0;
      var blendedRot.z = 0;
      var blendedRot.w = 1;
      var blendedPos.x = 0;
      var blendedPos.y = 0;
      var blendedPos.z = 0;
      var blendedScale.x = 0;
      var blendedScale.y = 0;
      var blendedScale.z = 0;
      if (this.triangles.length <= this.currentTriangle) {
        triangle = null;
      }
      triangle = triangle.array[this.currentTriangle];
      var def = object.defaultMatrix;
      this.defaultPoseQuat.x = def._12;
      this.defaultPoseQuat.y = def._13;
      this.defaultPoseQuat.z = def._21;
      this.defaultPoseQuat.w = def._23;
      while (triangle.length > 0) {
        if (triangle.length <= 0) {
          point = null;
        }
        point = triangle.array[0];
        ptIndex = 0;
        ptIndex++;
        if (this.weights.length <= ptIndex) {
          var w = 0;
        }
        w = this.weights.bytes[ptIndex << 3];
        if (w == 0) {
          continue;
        }
        if (object.matrices.length <= ptIndex) {
          var matrix = null;
        }
        matrix = object.matrices.array[ptIndex];
        if (matrix == null) {
          continue;
        }
        blendedPos.x = blendedPos.x + matrix._41 * w;
        blendedPos.y = blendedPos.y + matrix._42 * w;
        blendedPos.z = blendedPos.z + matrix._43 * w;
        blendedScale.x = blendedScale.x + matrix._11 * w;
        blendedScale.y = blendedScale.y + matrix._22 * w;
        blendedScale.z = blendedScale.z + matrix._33 * w;
        if (this.blendQuats.length <= ptIndex) {
        }
        this.blendQuats.array[ptIndex].x = matrix._12;
        this.blendQuats.array[ptIndex].y = matrix._13;
        this.blendQuats.array[ptIndex].z = matrix._21;
        this.blendQuats.array[ptIndex].w = matrix._23;
      }
      // weightedBlend@4365
      this.workQuat.weightedBlend(this.blendQuats, this.weights, this.defaultPoseQuat);
      outMatrix._41 = blendedPos.x;
      outMatrix._42 = blendedPos.y;
      outMatrix._43 = blendedPos.z;
      outMatrix._11 = blendedScale.x;
      outMatrix._22 = blendedScale.y;
      outMatrix._33 = blendedScale.z;
      outMatrix._12 = this.workQuat.x;
      outMatrix._13 = this.workQuat.y;
      outMatrix._21 = this.workQuat.z;
      outMatrix._23 = this.workQuat.w;
      if (!decompose) {
        // recomposeMatrix@4200
        outMatrix.recomposeMatrix(outMatrix);
      }
      if (object.targetSkin != null) {
        if (object.targetSkin.jointsData.length <= object.targetJoint) {
        }
        object.targetSkin.jointsData.array[object.targetJoint].currentRelPos = outMatrix;
        object.targetSkin.jointsUpdated = true;
      }
      if (object.targetObject != null) {
        object.targetObject.defaultTransform = outMatrix;
        if (true) {
          object.targetObject.flags = object.targetObject.flags || 1;
        }
        object.targetObject.flags = object.targetObject.flags && 1 ^ -1;
        if (true) {
          if (object.targetObject.flags && 131072 != 0) {
            object.targetObject.flags = object.targetObject.flags || 262144;
          }
        }
      }
    }
  }

  function bind(_: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.triangles = <none>(alloc_array([missing expr], 0));
    this.currentTriangle = -1;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // resetSmooth@10393
    this.resetSmooth();
    var animMap = new haxe.ds.StringMap@137();
    var allObjects = new haxe.ds.StringMap@137();
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      0++;
      if (!point.animation.isInstance) {
        point.animation = point.animation.speed(object);
      }
      point.animation.onAnimEnd(object);
      // alloc_array@333
      // <none>@334
      point.objects = <none>(alloc_array([missing expr], 0));
      // getObjects@4378
      while (point.animation.getObjects().length > 0) {
        if (point.animation.getObjects().length <= 0) {
          var animObject = null;
        }
        animObject = point.animation.getObjects().array[0];
        0++;
        // get@532
        var ourObject = allObjects.get(animObject.objectName);
        if (ourObject == null) {
          ourObject = new h3d.anim.BlendSpaceObject@22254(animObject.objectName);
          ourObject.targetJoint = animObject.targetJoint;
          ourObject.targetSkin = animObject.targetSkin;
          ourObject.targetObject = animObject.targetObject;
          if (ourObject.targetSkin != null) {
            if (ourObject.targetSkin.skinData.allJoints.length <= ourObject.targetJoint) {
            }
            // decomposeMatrix@4199
            ourObject.defaultMatrix.decomposeMatrix(ourObject.targetSkin.skinData.allJoints.array[ourObject.targetJoint].defMat);
          }
          // load@4183
          ourObject.defaultMatrix.load(h3d._Matrix.$Matrix_Impl_.IDENTITY_DECOMPOSED);
          // set@533
          allObjects.set(animObject.objectName, ourObject);
          // push@64
        }
        // push@64
      }
    }
    // triangulate@10399
    this.triangulate();
  }

  function unbind(_: <none>) {
    // unbind@4371
    this.unbind(objectName);
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      0++;
      point.animation.name(objectName);
    }
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    a = a;
    if (a == null) {
      a = new h3d.anim.BlendSpace2D@1154(this.name, null);
      a.xSmooth = this.xSmooth;
      a.ySmooth = this.ySmooth;
      a.scaleSpeedOutsideOfBounds = this.scaleSpeedOutsideOfBounds;
    }
    // clone@4380
    // alloc_array@333
    // <none>@334
    a.points = <none>(alloc_array([missing expr], 0));
    // resize@83
    a.points.resize(this.points.length);
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      var i = 0;
      i++;
      if (point.animation != null) {
      }
      if (a.points.length <= i) {
      }
      a.points.array[i] = new h3d.anim.BlendSpace2DPoint@20302(point.x, point.y, null, point.keepSync);
    }
    return a;
  }

  function update(_: Float): Float {
    var speed = this.speed;
    this.speed = 0;
    // update@4389
    var dt2 = this.update(dt);
    this.speed = speed;
    var r.x = 1 / 1 + 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt + 0.48 * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt + 0.235 * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * this.xSmoothed - this.x + this.xVelocity + this.xSmoothed - this.x * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt + this.x;
    var r.v = 1 / 1 + 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt + 0.48 * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt + 0.235 * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt * this.xVelocity - this.xVelocity + this.xSmoothed - this.x * 2.77258872224 / this.xSmooth + 0.00001 / 2 * 2.77258872224 / this.xSmooth + 0.00001 / 2 * dt;
    this.xSmoothed = r.x;
    this.xVelocity = r.v;
    this.currentTriangle = -1;
    this.xSmoothed = this.x;
    r.x = 1 / 1 + 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt + 0.48 * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt + 0.235 * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * this.ySmoothed - this.y + this.yVelocity + this.ySmoothed - this.y * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt + this.y;
    r.v = 1 / 1 + 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt + 0.48 * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt + 0.235 * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt * this.yVelocity - this.yVelocity + this.ySmoothed - this.y * 2.77258872224 / this.ySmooth + 0.00001 / 2 * 2.77258872224 / this.ySmooth + 0.00001 / 2 * dt;
    this.ySmoothed = r.x;
    this.yVelocity = r.v;
    this.currentTriangle = -1;
    this.ySmoothed = this.y;
    var scale = 1;
    scale = scale / this.animBlendLength;
    if (this.scaleSpeedOutsideOfBounds) {
      scale = scale * this.outsideSpeedScale;
    }
    this.frame = this.frame + dt * scale % 1;
    // updateCurrentTriangle@10400
    this.updateCurrentTriangle();
    if (0 > this.currentTriangle) {
      return dt2;
    }
    var triangle = if (this.triangles.length <= this.currentTriangle) {
      null;
    } else {
      triangle.array[this.currentTriangle];
    };
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      0++;
      if (point.keepSync) {
        // getDuration@4368
        var newTime = point.animation.getDuration() * this.frame;
      }
      newTime = point.animation.frame / point.animation.speed * point.animation.sampling + dt;
      // contains@73
      if (triangle.contains(point)) {
        var delta = newTime - point.animation.frame / point.animation.speed * point.animation.sampling;
      }
      point.animation.frameCount(newTime * point.animation.speed * point.animation.sampling);
    }
    return dt2;
  }

  function triangulate() {
    // alloc_array@333
    // <none>@334
    this.triangles = <none>(alloc_array([missing expr], 0));
    var xMin = $Math.POSITIVE_INFINITY;
    var xMax = $Math.NEGATIVE_INFINITY;
    var yMin = $Math.POSITIVE_INFINITY;
    var yMax = $Math.NEGATIVE_INFINITY;
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      0++;
      if (point.x <= xMin) {
        xMin = point.x;
      }
      if (xMax <= point.x) {
        xMax = point.x;
      }
      yMin = point.y;
      if (yMax <= point.y) {
        yMax = point.y;
      }
    }
    // alloc_array@333
    // <none>@334
    var h2dPoints = <none>(alloc_array([missing expr], 0));
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        point = null;
      }
      point = this.points.array[0];
      0++;
      var x = point.x - reg21 / xMax - reg21;
      var y = point.y - yMin / yMax - yMin;
      // push@64
    }
    // triangulate@29277
    var triangulation = triangulate(h2dPoints);
    if (triangulation == null) {
      // thrown@23
      throw thrown("triangulation failed")
    }
    while (triangulation.length > 0) {
      if (triangulation.length <= 0) {
        var triTriangle = null;
      }
      triTriangle = triangulation.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      var triangle = <none>(alloc_array([missing expr], 0));
      // indexOf@75
      if (this.points.length <= h2dPoints.indexOf(triTriangle.p1, null)) {
      }
      if (triangle.length <= 0) {
        // __expand@84
        triangle.__expand(0);
      }
      triangle.array[0] = this.points.array[h2dPoints.indexOf(triTriangle.p1, null)];
      // indexOf@75
      if (this.points.length <= h2dPoints.indexOf(triTriangle.p2, null)) {
      }
      if (triangle.length <= 1) {
        // __expand@84
        triangle.__expand(1);
      }
      triangle.array[1] = this.points.array[h2dPoints.indexOf(triTriangle.p2, null)];
      // indexOf@75
      if (this.points.length <= h2dPoints.indexOf(triTriangle.p3, null)) {
      }
      if (triangle.length <= 2) {
        // __expand@84
        triangle.__expand(2);
      }
      triangle.array[2] = this.points.array[h2dPoints.indexOf(triTriangle.p3, null)];
      // push@64
    }
  }

  function updateCurrentTriangle() {
    if (1 > this.triangles.length) {
      return;
    }
    if (this.currentTriangle == -1) {
      var _this.x = this.xSmoothed;
      var _this.y = this.ySmoothed;
      var collided = false;
      while (this.triangles.length > 0) {
        if (this.triangles.length <= 0) {
          var tri = null;
        }
        tri = this.triangles.array[0];
        var triIndex = 0;
        triIndex++;
        if (tri.length <= 0) {
        }
        var colTri.a.x = tri.array[0].x;
        if (tri.length <= 0) {
        }
        var colTri.a.y = tri.array[0].y;
        if (tri.length <= 1) {
        }
        var colTri.b.x = tri.array[1].x;
        if (tri.length <= 1) {
        }
        var colTri.b.y = tri.array[1].y;
        if (tri.length <= 2) {
        }
        var colTri.c.x = tri.array[2].x;
        if (tri.length <= 2) {
        }
        var colTri.c.y = tri.array[2].y;
        var colTri.area = 0.000000000000000011315;
        if (reg24 == 0.000000000000000011315) {
          colTri.area = colTri.a.y * colTri.b.x - colTri.a.x * colTri.b.y + colTri.b.y * colTri.c.x - colTri.b.x * colTri.c.y + colTri.c.y * colTri.a.x - colTri.c.x * colTri.a.y * -0.5;
          var colTri.invArea = 1 / colTri.area;
        }
        if (colTri.area == 0.000000000000000011315) {
          colTri.area = colTri.a.y * colTri.b.x - colTri.a.x * colTri.b.y + colTri.b.y * colTri.c.x - colTri.b.x * colTri.c.y + colTri.c.y * colTri.a.x - colTri.c.x * colTri.a.y * -0.5;
          colTri.invArea = 1 / colTri.area;
        }
        var bary.y = colTri.invArea * 0.5 * colTri.a.y * colTri.c.x - colTri.a.x * colTri.c.y + colTri.c.y - colTri.a.y * _this.x + colTri.a.x - colTri.c.x * _this.y;
        var bary.z = colTri.invArea * 0.5 * colTri.a.x * colTri.b.y - colTri.a.y * colTri.b.x + colTri.a.y - colTri.b.y * _this.x + colTri.b.x - colTri.a.x * _this.y;
        var bary.x = 1 - bary.y - bary.z;
        this.currentTriangle = triIndex;
        if (this.weights.length <= 0) {
          // __expand@196
          this.weights.__expand(0);
        }
        this.weights.bytes[0 << 3] = bary.x;
        if (this.weights.length <= 1) {
          // __expand@196
          this.weights.__expand(1);
        }
        this.weights.bytes[1 << 3] = bary.y;
        if (this.weights.length <= 2) {
          // __expand@196
          this.weights.__expand(2);
        }
        this.weights.bytes[2 << 3] = bary.z;
        collided = true;
        break;
      }
      if (this.currentTriangle == -1) {
        var closestDistanceSq = $Math.POSITIVE_INFINITY;
        var closestX = 0;
        var closestY = 0;
        while (this.triangles.length > 0) {
          if (this.triangles.length <= 0) {
          }
          reg4++;
          triIndex = 0;
          tri = this.triangles.array[0];
          while (3 > 0) {
            var i = 0;
            i++;
            var i2 = i + 1 % 3;
            if (tri.length <= i) {
              var p1 = null;
            }
            p1 = tri.array[i];
            if (tri.length <= i2) {
              var p2 = null;
            }
            p2 = tri.array[i2];
            var dx = p2.x - p1.x;
            var dy = p2.y - p1.y;
            var k = _this.x - p1.x * dx + _this.y - p1.y * dy / dx * dx + dy * dy;
            k = 0;
            k = 1;
            var mx = dx * k + p1.x - _this.x;
            var my = dy * k + p1.y - _this.y;
            var dist2SegmentSq = mx * mx + my * my;
            closestDistanceSq = dist2SegmentSq;
            this.currentTriangle = triIndex;
            closestX = mx;
            closestY = my;
            if (this.weights.length <= i) {
              // __expand@196
              this.weights.__expand(i);
            }
            this.weights.bytes[i << 3] = 1 - k;
            if (this.weights.length <= i + 1 % 3) {
              // __expand@196
              this.weights.__expand(i + 1 % 3);
            }
            this.weights.bytes[i + 1 % 3 << 3] = k;
            if (this.weights.length <= i + 2 % 3) {
              // __expand@196
              this.weights.__expand(i + 2 % 3);
            }
            this.weights.bytes[i + 2 % 3 << 3] = 0;
          }
        }
        closestX = closestX + _this.x;
        closestY = closestY + _this.y;
        // math_sqrt@15808
        var distClosesetToCenter = math_sqrt(closestX * closestX + closestY * closestY + 0 * 0) + 0.0000000001;
        // math_sqrt@15808
        var distToCenter = math_sqrt(_this.x * _this.x + _this.y * _this.y) + 0.0000000001;
        this.outsideSpeedScale = distToCenter / distClosesetToCenter;
      } else {
        this.outsideSpeedScale = 1;
      }
      if (this.currentTriangle == -1) {
        // thrown@23
        throw thrown("assert")
      }
      var maxWeightIndex = 0;
      if (this.weights.length <= 1) {
      }
      if (this.weights.length <= maxWeightIndex) {
      }
      maxWeightIndex = 1;
      if (this.weights.length <= 2) {
      }
      if (this.weights.length <= maxWeightIndex) {
      }
      maxWeightIndex = 2;
      if (this.triangles.length <= this.currentTriangle) {
      }
      if (null.array[this.currentTriangle].length <= maxWeightIndex) {
      }
      var strongestAnim = null.array[this.currentTriangle].array[maxWeightIndex].animation;
      if (this.prevAnimEventBind != strongestAnim) {
        if (this.prevAnimEventBind != null) {
          this.prevAnimEventBind.onEvent = null;
        }
        if (strongestAnim != null) {
          // closure : animEventHander@10401
          strongestAnim.onEvent = this.animEventHander;
        }
        this.prevAnimEventBind = strongestAnim;
      }
      this.animBlendLength = 0;
      var nulls = 0;
      var nullWeights = 0;
      if (this.triangles.length <= this.currentTriangle) {
      }
      while (null.array[this.currentTriangle].length > 0) {
        if (null.array[this.currentTriangle].length <= 0) {
          var point = null;
        }
        point = null.array[this.currentTriangle].array[0];
        i = 0;
        i++;
        if (point.animation != null) {
        }
        if (!point.keepSync) {
          nulls++;
          if (this.weights.length <= i) {
          }
          nullWeights = nullWeights + this.weights.bytes[i << 3];
        }
      }
      if (3 > nulls) {
        nullWeights = nullWeights / 3 - nulls;
      }
      if (this.triangles.length <= this.currentTriangle) {
      }
      while (null.array[this.currentTriangle].length > 0) {
        if (null.array[this.currentTriangle].length <= 0) {
          point = null;
        }
        point = null.array[this.currentTriangle].array[0];
        i = 0;
        i++;
        if (point.animation != null) {
          if (point.keepSync) {
            // getDuration@4368
            if (this.weights.length <= i) {
            }
            var blendLength = point.animation.getDuration() * this.weights.bytes[i << 3] + nullWeights;
            this.animBlendLength = this.animBlendLength + blendLength;
          }
        }
      }
    }
  }

  function animEventHander(_: <none>) {
    if (this.onEvent != null) {
      this.onEvent(name);
    }
  }

  function getBlendSpaceObjects(): hl.types.ArrayObj {
    return this.objects;
  }
}

class h3d.anim.$BlendSpaceObject extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.touchedThisFrame = false;
    this.defaultMatrix = new h3d.MatrixImpl@649();
    this.outMatrix = new h3d.MatrixImpl@649();
    // alloc_array@333
    // <none>@334
    this.matrices = <none>(alloc_array([missing expr], 0));
    // __constructor__@4895
    __constructor__(this, name);
  }
}

class h3d.anim.$BlendSpace2DPoint extends hl.Class {

  dynamic function __constructor__(y: Float, animation: Float, keepSync: h3d.anim.Animation, _: other) {
    keepSync = if (keepSync == null) {
      true;
    } else {
      keepSync;
    };
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.x = x;
    this.y = y;
    this.animation = animation;
    this.keepSync = keepSync;
  }
}

class h3d.anim.$BlendSpace2D extends hl.Class {
  var tmpMatrix: h3d.MatrixImpl;

  dynamic function simpleSpringDamper(v: Float, xGoal: Float, halfLife: Float, dt: Float): other {
    var damping = 2.77258872224 / halfLife + 0.00001;
    var half_damping = damping / 2;
    var j0 = x - xGoal;
    var j1 = v + j0 * half_damping;
    var eydt = 1 / 1 + half_damping * dt + 0.48 * half_damping * dt * half_damping * dt + 0.235 * half_damping * dt * half_damping * dt * half_damping * dt;
    return {v: eydt * v - j1 * half_damping * dt, x: eydt * j0 + j1 * dt + xGoal};
  }

  dynamic function fastNegexp(): Float {
    return 1 / 1 + x + 0.48 * x * x + 0.235 * x * x * x;
  }

  dynamic function __constructor__(points: <none>, _: hl.types.ArrayObj) {
    this.defaultPoseQuat = new h3d.Quat@656(null, null, null, null);
    [missing expr][0] = new h3d.Quat@656(null, null, null, null);
    [missing expr][1] = new h3d.Quat@656(null, null, null, null);
    [missing expr][2] = new h3d.Quat@656(null, null, null, null);
    this.blendQuats = [missing expr];
    this.workQuat = new h3d.Quat@656(null, null, null, null);
    this.dirtyPos = true;
    this.animBlendLength = 1;
    [missing expr][0 << 3] = 1;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    [missing expr][0 << 3] = 0;
    0++;
    this.weights = [missing expr];
    this.currentTriangle = -1;
    this.triangles = [missing expr];
    this.outsideSpeedScale = 1;
    this.yVelocity = 0;
    this.ySmoothed = 0;
    this.xVelocity = 0;
    this.xSmoothed = 0;
    this.scaleSpeedOutsideOfBounds = false;
    this.ySmooth = 0;
    this.y = 0;
    this.xSmooth = 0;
    this.x = 0;
    this.points = points;
  }

  dynamic function halfLifeToDamping(): Float {
    return 2.77258872224 / halfLife + 0.00001;
  }

  dynamic function criticalSpringDamper(v: Float, xGoal: Float, vGoal: Float, halfLife: Float, dt: Float): other {
    var damping = 2.77258872224 / halfLife + 0.00001;
    var c = xGoal + damping * vGoal / damping * damping / 4;
    var half_damping = damping / 2;
    var j0 = x - c;
    var j1 = v + j0 * half_damping;
    var eydt = 1 / 1 + half_damping * dt + 0.48 * half_damping * dt * half_damping * dt + 0.235 * half_damping * dt * half_damping * dt * half_damping * dt;
    return {v: eydt * v - j1 * half_damping * dt, x: eydt * j0 + j1 * dt + c};
  }
}

class h3d.anim.BlendSpaceObject extends h3d.anim.AnimatedObject {
  var matrices: hl.types.ArrayObj;
  var outMatrix: h3d.MatrixImpl;
  var defaultMatrix: h3d.MatrixImpl;
  var touchedThisFrame: Bool;

  static function __constructor__(name: h3d.anim.BlendSpaceObject, _: <none>) {
    this.touchedThisFrame = false;
    this.defaultMatrix = new h3d.MatrixImpl@649();
    this.outMatrix = new h3d.MatrixImpl@649();
    // alloc_array@333
    // <none>@334
    this.matrices = <none>(alloc_array([missing expr], 0));
    // __constructor__@4895
    __constructor__(this, name);
  }

  function clone(): h3d.anim.AnimatedObject {
    return new h3d.anim.BlendSpaceObject@22254(this.objectName);
  }
}

