// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$TrailOrientation extends hl.Enum {
  var Camera: other;

  dynamic function Right(_: Float, _: Float): other {
    return Right(reg0, reg1, reg2);
  }

  dynamic function Up(_: Float, _: Float): other {
    return Up(reg0, reg1, reg2);
  }
}

class hrt.prefab.l3d.$TrailPoint extends hl.Class {

  dynamic function __constructor__() {
    this.next = null;
    this.sizeMultiplier = 1;
    this.lifetime = 0;
    this.len = 0;
    this.speed = 0;
    this.color = -1;
    this.uz = 0;
    this.uy = 0;
    this.ux = 0;
    this.tz = 0;
    this.ty = 0;
    this.tx = 0;
    this.w = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
  }
}

class hrt.prefab.l3d.$TrailHead extends hl.Class {

  dynamic function __constructor__() {
    this.cooldown = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.nextTrail = null;
    this.generation = 0;
    this.numPoints = 0;
    this.totalLength = 0;
    this.firstPoint = null;
  }
}

class hrt.prefab.l3d.$TrailObj extends hl.Class {
  var tmpHead: other;
  var tmpNormal: h3d.VectorImpl;
  var tmpBinormal: h3d.VectorImpl;
  var tmpTangent: h3d.VectorImpl;
  var tmpColor: h3d.Vector4Impl;

  dynamic function __constructor__(parent: hrt.prefab.l3d.Trails, numTrails: h3d.scene.Object, _: Int) {
    this.lastUpdateDuration = 0;
    this.materialData = new dynobj@10325();
    this.pool = null;
    this.maxNumPoints = 0;
    this.autoTrackPosition = true;
    this.sizeMultiplier = 1;
    this.timeScale = 1;
    this.constantSpeedZ = 0;
    this.constantSpeedY = 0;
    this.constantSpeedX = 0;
    this.zOffset = 0;
    this.yOffset = 0;
    this.xOffset = 0;
    this.numVertsIndices = 0;
    this.nextTrailID = 0;
    this.firstFreePointID = 0;
    this.trailsPool = null;
    this.numTrails = numTrails;
    this.bounds = new h3d.col.Bounds@672();
    this.prefab = parentPrefab;
    // __constructor__@4413
    __constructor__(this, null, null, parent);
    // getMaterialProps@6243
    // set_props@4298
    // set_dynamicParameters@3490
    this.shader = new hrt.shader.BaseTrails@2314();
    // addShader@3472
    // setPriority@3343
    this.shader.setPriority(-999);
    this.colorShader = new h3d.shader.VertexColorAlpha@2315();
    // updateShader@6240
    this.updateShader();
    this.cooldown = 0;
    this.flags = this.flags || 1024;
    this.flags = this.flags || 512;
    // init@6233
    this.init();
  }
}

class hrt.prefab.l3d.TrailObj extends h3d.scene.Mesh {
  var points: other;
  var trails: other;
  var trailsPool: other;
  var firstFreePointID: Int;
  var nextTrailID: Int;
  var dprim: h3d.prim.RawPrimitive;
  var vbuf: hl.types.ArrayBytes_hl_F32;
  var ibuf: hl.types.ArrayBytes_hl_UI16;
  var numVertsIndices: Int;
  var format: hxd.BufferFormat;
  var bounds: h3d.col.Bounds;
  var prefab: hrt.prefab.l3d.Trails;
  var xOffset: Float;
  var yOffset: Float;
  var zOffset: Float;
  var constantSpeedX: Float;
  var constantSpeedY: Float;
  var constantSpeedZ: Float;
  var timeScale: Float;
  var sizeMultiplier: Float;
  var cooldown: Float;
  var autoTrackPosition: Bool;
  var numTrails: Int;
  var shader: hrt.shader.BaseTrails;
  var colorShader: h3d.shader.VertexColorAlpha;
  var maxNumPoints: Int;
  var pool: other;
  var materialData: Dynamic;
  var lastUpdateDuration: Float;
  static var tmpHead: other;
  static var tmpNormal: h3d.VectorImpl;
  static var tmpBinormal: h3d.VectorImpl;
  static var tmpTangent: h3d.VectorImpl;
  static var tmpColor: h3d.Vector4Impl;

  static function __constructor__(parentPrefab: hrt.prefab.l3d.TrailObj, parent: hrt.prefab.l3d.Trails, numTrails: h3d.scene.Object, _: Int) {
    this.lastUpdateDuration = 0;
    this.materialData = new dynobj@10325();
    this.pool = null;
    this.maxNumPoints = 0;
    this.autoTrackPosition = true;
    this.sizeMultiplier = 1;
    this.timeScale = 1;
    this.constantSpeedZ = 0;
    this.constantSpeedY = 0;
    this.constantSpeedX = 0;
    this.zOffset = 0;
    this.yOffset = 0;
    this.xOffset = 0;
    this.numVertsIndices = 0;
    this.nextTrailID = 0;
    this.firstFreePointID = 0;
    this.trailsPool = null;
    this.numTrails = numTrails;
    this.bounds = new h3d.col.Bounds@672();
    this.prefab = parentPrefab;
    // __constructor__@4413
    __constructor__(this, null, null, parent);
    // getMaterialProps@6243
    // set_props@4298
    // set_dynamicParameters@3490
    this.shader = new hrt.shader.BaseTrails@2314();
    // addShader@3472
    // setPriority@3343
    this.shader.setPriority(-999);
    this.colorShader = new h3d.shader.VertexColorAlpha@2315();
    // updateShader@6240
    this.updateShader();
    this.cooldown = 0;
    this.flags = this.flags || 1024;
    this.flags = this.flags || 512;
    // init@6233
    this.init();
  }

  function calcMaxTrailPoints(): Int {
    // math_ceil@621
    return math_ceil(this.prefab.lifetime * this.prefab.framerate) + 2;
  }

  function setConstantSpeed(y: Float, z: Float, _: Float) {
    this.constantSpeedX = x;
    this.constantSpeedY = y;
    this.constantSpeedZ = z;
  }

  function calcMaxVertexes(): Int {
    // calcMaxTrailPoints@6228
    var pointsPerTrail = this.calcMaxTrailPoints();
    var vertsPerTrail = pointsPerTrail << 1;
    var num = vertsPerTrail * this.numTrails;
    if (num > 65534) {
      num = 65534;
    }
    return num;
  }

  function calcMaxIndexes(): Int {
    // calcMaxTrailPoints@6228
    var pointsPerTrail = this.calcMaxTrailPoints();
    var indicesPerTrail = pointsPerTrail - 1 * 6;
    return indicesPerTrail * this.numTrails;
  }

  function dispose() {
    if (this.dprim != null) {
      // dispose@6275
      this.dprim.dispose();
      this.dprim = null;
    }
    var alloc = get();
    if (this.vbuf != null) {
      // disposeFloats@4511
      alloc.disposeFloats(this.vbuf);
      this.vbuf = null;
    }
    if (this.ibuf != null) {
      // disposeIndexes@4513
      alloc.disposeIndexes(this.ibuf);
      this.ibuf = null;
    }
  }

  function init() {
    // dispose@6232
    this.dispose();
    var alloc = get();
    if (this.format == null) {
      if (this.prefab.useColor) {
        this.format = get_POS3D_NORMAL_UV_RGBA();
      } else {
        this.format = get_POS3D_NORMAL_UV();
      }
    }
    // calcMaxVertexes@6230
    // allocFloats@4510
    this.vbuf = alloc.allocFloats(this.calcMaxVertexes() * this.format.stride);
    // calcMaxIndexes@6231
    // allocIndexes@4512
    this.ibuf = alloc.allocIndexes(this.calcMaxIndexes());
    this.pool = null;
    this.firstFreePointID = 0;
    // calcMaxTrailPoints@6228
    this.maxNumPoints = this.calcMaxTrailPoints() * this.numTrails;
    if (this.maxNumPoints <= 0) {
      this.maxNumPoints = 1;
    }
    // alloc_carray@25691
    this.points = alloc_carray(hrt.prefab.l3d.$TrailPoint.__type__, this.maxNumPoints);
    // alloc_carray@25691
    this.trails = alloc_carray(hrt.prefab.l3d.$TrailHead.__type__, this.numTrails);
    while (this.numTrails - 1 > 0) {
      var i = 0;
      i++;
      this.trails[i].nextTrail = this.trails[i + 1];
    }
    this.trailsPool = this.trails[0];
  }

  function allocPoint(): other {
    var r = null;
    if (this.pool != null) {
      r = this.pool;
      this.pool = r.next;
    } else {
      if (this.maxNumPoints <= this.firstFreePointID) {
        return null;
      }
      reg4++;
      this.firstFreePointID = reg4;
      r = this.points[this.firstFreePointID];
    }
    r.next = null;
    r.len = 0;
    return r;
  }

  function allocTrail(): other {
    if (this.trailsPool == null) {
      // thrown@23
      throw thrown("assert")
    }
    var r = this.trailsPool;
    this.trailsPool = this.trailsPool.nextTrail;
    return r;
  }

  function disposeTrail(_: other) {
    t.firstPoint = null;
    t.totalLength = 0;
    t.numPoints = 0;
    t.generation++;
    t.generation = t.generation;
    t.nextTrail = this.trailsPool;
    this.trailsPool = t;
  }

  function disposePoint(_: other) {
    p.next = this.pool;
    this.pool = p;
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    var p = this.parent;
    // alloc_array@333
    // <none>@334
    var fxAnim = <none>(alloc_array([missing expr], 0));
    while (p != null) {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(p)) {
        var fx = p;
      }
      fx = null;
      if (fx != null) {
        // push@64
      }
      p = p.parent;
    }
    while (fxAnim.length > 0) {
      if (fxAnim.length <= 0) {
        fx = null;
      }
      fx = fxAnim.array[0];
      0++;
      if (fx.trails != null) {
        // remove@74
      }
    }
    // dispose@6232
    this.dispose();
  }

  function reset() {
    while (this.numTrails > 0) {
      var i = 0;
      i++;
      var t = this.trails[i];
      var p = t.firstPoint;
      while (p != null) {
        var n = p.next;
        // disposePoint@6237
        this.disposePoint(p);
        p = n;
      }
      // disposeTrail@6236
      this.disposeTrail(t);
    }
  }

  function updateShader() {
    this.shader.constModified = true;
    this.shader.uvRepeat__ = this.prefab.uvRepeat.constructorIndex;
    // removeShader@3476
    if (this.prefab.useColor) {
      // addShader@3472
    }
  }

  function updateOrientation(_: other) {
    switch (this.prefab.orientation.constructorIndex) {
      case 0:
        // getScene@3918
        var cam = this.getScene().camera.pos;
        var vcamx = cam.x - p.x;
        var vcamy = cam.y - p.y;
        var vcamz = cam.z - p.z;
        // math_sqrt@15808
        var invNorm = 1 / math_sqrt(vcamx * vcamx + vcamy * vcamy + vcamz * vcamz);
        p.ux = vcamx * invNorm;
        p.uy = vcamy * invNorm;
        p.uz = vcamz * invNorm;
      case 1:
        var x = this.prefab.orientation.0;
        var y = this.prefab.orientation.1;
        var z = this.prefab.orientation.2;
        p.ux = x;
        p.uy = y;
        p.uz = z;
      case 2:
        x = this.prefab.orientation.0;
        y = this.prefab.orientation.1;
        z = this.prefab.orientation.2;
        p.ux = x;
        p.uy = y;
        p.uz = z;
    }
  }

  function addPoint(x: other, y: Float, z: Float, _: Float) {
    var prev = head.firstPoint;
    var len = 0;
    if (prev != null) {
      var lenSq = x - prev.x * x - prev.x + y - prev.y * y - prev.y + z - prev.z * z - prev.z;
      // math_sqrt@15808
      len = math_sqrt(lenSq);
      return;
    }
    // allocPoint@6234
    var point = this.allocPoint();
    if (point == null) {
      return;
    }
    point.x = x;
    point.y = y;
    point.z = z;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    if (prev != null) {
      _this.x = x - prev.x;
      _this.y = y - prev.y;
      _this.z = z - prev.z;
    }
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    point.tx = _this.x;
    point.ty = _this.y;
    point.tz = _this.z;
    point.color = this.prefab.color;
    point.lifetime = this.prefab.lifetime;
    point.sizeMultiplier = this.sizeMultiplier;
    point.w = this.prefab.startWidth * point.sizeMultiplier;
    point.len = len;
    if (prev != null) {
    }
    point.speed = 0;
    point.next = prev;
    head.firstPoint = point;
    head.totalLength = head.totalLength + point.len;
    head.numPoints++;
    head.numPoints = head.numPoints;
  }

  function getMaterialProps(): Dynamic {
    var name = h3d.mat.$MaterialSetup.current.name;
    // field@15987
    var p = field(this.materialData, name);
    if (p == null) {
      p = h3d.mat.$MaterialSetup.current.emptyMat("trail3D");
      // setField@15989
      setField(this.materialData, name, p);
    }
    return p;
  }

  function onDprimContextLost(): other {
    if (this.prefab.useColor) {
    } else {
      this.format = get_POS3D_NORMAL_UV();
    }
    return {bounds: this.bounds, format: get_POS3D_NORMAL_UV(), ibuf: this.ibuf, vbuf: this.vbuf};
  }

  function sync(_: h3d.scene.RenderContext) {
    var t = sys_time();
    // sync@3931
    this.sync(ctx);
    // update@6247
    this.update(ctx.elapsedTime * this.timeScale);
    this.lastUpdateDuration = sys_time() - t;
  }

  function updateTrail(dt: other, x: Float, y: Float, z: Float, _: Float) {
    t.x = x;
    t.y = y;
    t.z = z;
    t.cooldown = t.cooldown - dt;
    t.cooldown = 1 / this.prefab.framerate;
    // addPoint@6242
    addPoint(this, t, x, y, z);
    var cur = t.firstPoint;
    if (cur == null) {
      return;
    }
    var lastPointAlive = null;
    var totalLength = 0;
    while (cur != null) {
      cur.lifetime = cur.lifetime - dt;
      t = cur.lifetime / this.prefab.lifetime;
      cur.w = this.prefab.endWidth + t * this.prefab.startWidth - this.prefab.endWidth * cur.sizeMultiplier;
      totalLength = totalLength + cur.len;
      lastPointAlive = cur;
      cur = lastPointAlive.next;
    }
    t.totalLength = totalLength;
    if (lastPointAlive == null) {
      if (t.firstPoint != null) {
        var dyingPoint = t.firstPoint;
        while (dyingPoint != null) {
          var n = dyingPoint.next;
          // disposePoint@6237
          this.disposePoint(dyingPoint);
          t.numPoints--;
          t.numPoints = t.numPoints;
          dyingPoint = n;
        }
        t.firstPoint = null;
      }
      return;
    }
    if (lastPointAlive.next == null) {
      return;
    }
    dyingPoint = lastPointAlive.next;
    var alivePointLifetime = lastPointAlive.lifetime;
    var alpha = -dyingPoint.lifetime / alivePointLifetime - dyingPoint.lifetime;
    while (dyingPoint != null) {
      n = dyingPoint.next;
      // disposePoint@6237
      this.disposePoint(dyingPoint);
      t.numPoints--;
      t.numPoints = t.numPoints;
      dyingPoint = n;
    }
    lastPointAlive.next = null;
    var lastX = lastPointAlive.x;
    var lastY = lastPointAlive.y;
    var lastZ = lastPointAlive.z;
    var xDelta = lastX - dyingPoint.x;
    var yDelta = lastY - dyingPoint.y;
    var zDelta = lastZ - dyingPoint.z;
    dyingPoint.x = xDelta * alpha + dyingPoint.x;
    dyingPoint.y = yDelta * alpha + dyingPoint.y;
    dyingPoint.z = zDelta * alpha + dyingPoint.z;
    dyingPoint.len = 0;
    // math_sqrt@15808
    var len = math_sqrt(xDelta * xDelta + yDelta * yDelta + zDelta * zDelta);
    t.totalLength = t.totalLength - lastPointAlive.len - len;
    lastPointAlive.len = len;
    var _this.x = lastX - dyingPoint.x;
    var _this.y = lastY - dyingPoint.y;
    var _this.z = lastZ - dyingPoint.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    dyingPoint.tx = _this.x;
    dyingPoint.ty = _this.y;
    dyingPoint.tz = _this.z;
    dyingPoint.w = this.prefab.endWidth * dyingPoint.sizeMultiplier;
    dyingPoint.lifetime = 0;
    if (dyingPoint.next != null) {
      var p = dyingPoint.next;
      dyingPoint.next = null;
      while (p != null) {
        n = p.next;
        // disposePoint@6237
        this.disposePoint(p);
        t.numPoints--;
        t.numPoints = t.numPoints;
        t.totalLength = t.totalLength - p.len;
        p = n;
      }
    }
  }

  function update(_: Float) {
    this.cooldown = this.cooldown - dt;
    // getScene@3918
    var sceneAbs.x = 0;
    var sceneAbs.y = 0;
    var sceneAbs.z = 0;
    sceneAbs.x = this.getScene().absPos._41;
    sceneAbs.y = this.getScene().absPos._42;
    sceneAbs.z = this.getScene().absPos._43;
    if (this.xOffset == sceneAbs.x) {
      if (this.yOffset == sceneAbs.y) {
      }
    }
    if (this.zOffset != sceneAbs.z) {
      var xDelta = sceneAbs.x - this.xOffset;
      var yDelta = sceneAbs.y - this.yOffset;
      var zDelta = sceneAbs.z - this.zOffset;
      while (this.numTrails > 0) {
        var i = 0;
        i++;
        var trail = this.trails[i];
        var cur = trail.firstPoint;
        while (cur != null) {
          cur.x = cur.x + xDelta;
          cur.y = cur.y + yDelta;
          cur.z = cur.z + zDelta;
          cur = cur.next;
        }
      }
      this.xOffset = sceneAbs.x;
      this.yOffset = sceneAbs.y;
      this.zOffset = sceneAbs.z;
    }
    if (this.constantSpeedX == 0) {
      if (this.constantSpeedY == 0) {
      }
    }
    if (this.constantSpeedZ != 0) {
      while (this.numTrails > 0) {
        i = 0;
        i++;
        trail = this.trails[i];
        cur = trail.firstPoint;
        while (cur != null) {
          cur.x = cur.x + this.constantSpeedX * dt;
          cur.y = cur.y + this.constantSpeedY * dt;
          cur.z = cur.z + this.constantSpeedZ * dt;
          cur = cur.next;
        }
      }
    }
    if (this.autoTrackPosition) {
      // syncPos@3933
      this.syncPos();
      // calcAbsPos@3930
      this.calcAbsPos();
      // updateTrail@6246
      updateTrail(this, this.trails[0], dt, this.absPos._41, this.absPos._42, this.absPos._43);
    }
  }

  function getLodIndex(): Int {
    return 0;
  }

  function emit(_: h3d.scene.RenderContext) {
    if (this.dprim == null) {
      this.dprim = new h3d.prim.RawPrimitive@2310([missing expr], true);
      // closure : onDprimContextLost@6244
      if (reg2.onDprimContextLost == null) {
      } else {
        // closure : <none>@25692
      }
      this.dprim.onContextLost = reg2.onDprimContextLost.<none>;
      // set_primitive@4405
    }
    // emit@4400
    reg2.emit(ctx);
    var buffer = this.vbuf;
    var indices = this.ibuf;
    var count = 0;
    this.numVertsIndices = 0;
    var baseScale.x = 1;
    var baseScale.y = 1;
    var baseScale.z = 1;
    if (this.prefab.useScale) {
      var scale.x = 0;
      var scale.y = 0;
      var scale.z = 0;
      // math_sqrt@15808
      scale.x = math_sqrt(this.absPos._11 * this.absPos._11 + this.absPos._12 * this.absPos._12 + this.absPos._13 * this.absPos._13);
      // math_sqrt@15808
      scale.y = math_sqrt(this.absPos._21 * this.absPos._21 + this.absPos._22 * this.absPos._22 + this.absPos._23 * this.absPos._23);
      // math_sqrt@15808
      scale.z = math_sqrt(this.absPos._31 * this.absPos._31 + this.absPos._32 * this.absPos._32 + this.absPos._33 * this.absPos._33);
      scale.x = scale.x * -1;
      scale.y = scale.y * -1;
      scale.z = scale.z * -1;
      baseScale.x = scale.x;
      baseScale.y = scale.y;
      baseScale.z = scale.z;
    }
    if (this.prefab.useMagnification) {
      // getScene@3918
      var cam = reg2.getScene().camera.pos;
      // math_sqrt@15808
      var dist = math_sqrt(cam.x - this.absPos._41 * cam.x - this.absPos._41 + cam.y - this.absPos._42 * cam.y - this.absPos._42 + cam.z - this.absPos._43 * cam.z - this.absPos._43);
      dist = this.prefab.magnificationMaxDist;
      var magScale = dist / this.prefab.magnificationRefDist;
      if (!this.prefab.useMinify) {
        magScale = 1;
      }
      baseScale.x = baseScale.x * magScale;
      baseScale.y = baseScale.y * magScale;
      baseScale.z = baseScale.z * magScale;
    }
    var segmentIndex = 0;
    var orientRight = if (this.prefab.orientation.constructorIndex == 2) {
      true;
    } else {
      false;
    };
    var customAxis = if (orientRight) {
      hrt.prefab.l3d.$TrailObj.tmpBinormal;
    } else {
      hrt.prefab.l3d.$TrailObj.tmpNormal;
    };
    var computedAxis = if (orientRight) {
      hrt.prefab.l3d.$TrailObj.tmpNormal;
    } else {
      hrt.prefab.l3d.$TrailObj.tmpBinormal;
    };
    this.bounds.xMin = 100000000000000000000;
    this.bounds.xMax = -100000000000000000000;
    this.bounds.yMin = 100000000000000000000;
    this.bounds.yMax = -100000000000000000000;
    this.bounds.zMin = 100000000000000000000;
    this.bounds.zMax = -100000000000000000000;
    while (this.numTrails > 0) {
      var i = 0;
      i++;
      var trail = this.trails[i];
      if (trail.firstPoint == null) {
        continue;
      }
      var cur = trail.firstPoint;
      var totalLen = trail.totalLength;
      var _this.x = trail.x - cur.x;
      var _this.y = trail.y - cur.y;
      var _this.z = trail.z - cur.z;
      var curToHeadSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
      hrt.prefab.l3d.$TrailObj.tmpHead.x = trail.x;
      hrt.prefab.l3d.$TrailObj.tmpHead.y = trail.y;
      hrt.prefab.l3d.$TrailObj.tmpHead.z = trail.z;
      // math_sqrt@15808
      var tangent.x = _this.x * 1 / math_sqrt(0);
      var tangent.y = _this.y * 1 / math_sqrt(0);
      var tangent.z = _this.z * 1 / math_sqrt(0);
      hrt.prefab.l3d.$TrailObj.tmpHead.tx = tangent.x;
      hrt.prefab.l3d.$TrailObj.tmpHead.ty = tangent.y;
      hrt.prefab.l3d.$TrailObj.tmpHead.tz = tangent.z;
      hrt.prefab.l3d.$TrailObj.tmpHead.color = this.prefab.color;
      hrt.prefab.l3d.$TrailObj.tmpHead.w = this.prefab.startWidth * this.sizeMultiplier;
      hrt.prefab.l3d.$TrailObj.tmpHead.next = cur;
      hrt.prefab.l3d.$TrailObj.tmpHead.lifetime = this.prefab.lifetime;
      // math_sqrt@15808
      hrt.prefab.l3d.$TrailObj.tmpHead.len = math_sqrt(curToHeadSq);
      hrt.prefab.l3d.$TrailObj.tmpHead.speed = cur.speed;
      totalLen = totalLen + hrt.prefab.l3d.$TrailObj.tmpHead.len;
      cur = hrt.prefab.l3d.$TrailObj.tmpHead;
      if (cur.next == null) {
        continue;
      }
      var len = 0;
      while (cur != null) {
        switch (this.prefab.uvMode.constructorIndex) {
          case 0:
            var u = totalLen - len / totalLen;
          case 1:
            u = totalLen - len;
          case 2:
            u = len;
          case 3:
            u = 1 - cur.lifetime / this.prefab.lifetime;
        }
        // updateOrientation@6241
        reg2.updateOrientation(cur);
        customAxis.x = cur.ux;
        customAxis.y = cur.uy;
        customAxis.z = cur.uz;
        hrt.prefab.l3d.$TrailObj.tmpTangent.x = cur.tx;
        hrt.prefab.l3d.$TrailObj.tmpTangent.y = cur.ty;
        hrt.prefab.l3d.$TrailObj.tmpTangent.z = cur.tz;
        computedAxis.x = customAxis.y * hrt.prefab.l3d.$TrailObj.tmpTangent.z - customAxis.z * hrt.prefab.l3d.$TrailObj.tmpTangent.y;
        computedAxis.y = customAxis.z * hrt.prefab.l3d.$TrailObj.tmpTangent.x - customAxis.x * hrt.prefab.l3d.$TrailObj.tmpTangent.z;
        computedAxis.z = customAxis.x * hrt.prefab.l3d.$TrailObj.tmpTangent.y - customAxis.y * hrt.prefab.l3d.$TrailObj.tmpTangent.x;
        // math_sqrt@15808
        computedAxis.x = computedAxis.x * 1 / math_sqrt(0);
        computedAxis.y = computedAxis.y * 1 / math_sqrt(0);
        computedAxis.z = computedAxis.z * 1 / math_sqrt(0);
        this.bounds.xMin = cur.x;
        this.bounds.xMax = cur.x;
        this.bounds.yMin = cur.y;
        this.bounds.yMax = cur.y;
        this.bounds.zMin = cur.z;
        this.bounds.zMax = cur.z;
        reg43++;
        if (buffer.length <= count) {
          // __expand@230
          buffer.__expand(count);
        }
        buffer.bytes[count << 2] = cur.x + hrt.prefab.l3d.$TrailObj.tmpBinormal.x * cur.w * baseScale.x;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = cur.y + hrt.prefab.l3d.$TrailObj.tmpBinormal.y * cur.w * baseScale.y;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = cur.z + hrt.prefab.l3d.$TrailObj.tmpBinormal.z * cur.w * baseScale.z;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.x;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.y;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.z;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = u;
        reg43++;
        if (buffer.length <= reg43) {
          // __expand@230
          buffer.__expand(reg43);
        }
        buffer.bytes[reg43 << 2] = 0;
        if (this.prefab.useColor) {
          reg54++;
          if (buffer.length <= reg43) {
          }
          buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.x;
          reg54++;
          if (buffer.length <= reg54) {
          }
          buffer.bytes[reg54 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.y;
          reg54++;
          if (buffer.length <= reg54) {
          }
          buffer.bytes[reg54 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.z;
          reg54++;
          if (buffer.length <= reg54) {
          }
          buffer.bytes[reg54 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.w;
        }
        reg43++;
        if (buffer.length <= reg54) {
        }
        buffer.bytes[reg54 << 2] = cur.x + hrt.prefab.l3d.$TrailObj.tmpBinormal.x * -cur.w * baseScale.x;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = cur.y + hrt.prefab.l3d.$TrailObj.tmpBinormal.y * -cur.w * baseScale.y;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = cur.z + hrt.prefab.l3d.$TrailObj.tmpBinormal.z * -cur.w * baseScale.z;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.x;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.y;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpNormal.z;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = u;
        reg43++;
        if (buffer.length <= reg43) {
        }
        buffer.bytes[reg43 << 2] = 1;
        if (this.prefab.useColor) {
          reg43++;
          if (buffer.length <= reg43) {
          }
          buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.x;
          reg43++;
          if (buffer.length <= reg43) {
          }
          buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.y;
          reg43++;
          if (buffer.length <= reg43) {
          }
          buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.z;
          reg43++;
          if (buffer.length <= reg43) {
          }
          buffer.bytes[reg43 << 2] = hrt.prefab.l3d.$TrailObj.tmpColor.w;
        }
        if (cur.next != null) {
          if (indices.length <= this.numVertsIndices) {
          }
          if (indices.length <= this.numVertsIndices + 1) {
          }
          if (indices.length <= this.numVertsIndices + 2) {
          }
          if (indices.length <= this.numVertsIndices + 3) {
          }
          if (indices.length <= this.numVertsIndices + 4) {
          }
          if (indices.length <= this.numVertsIndices + 5) {
          }
        }
        len = u + cur.len;
        segmentIndex++;
        cur = cur.next;
      }
      if (this.bounds.xMin <= this.bounds.xMax) {
        if (this.bounds.yMin <= this.bounds.yMax) {
        }
      }
    }
    var numVerts = reg43 / this.format.stride;
  }

  function draw(_: h3d.scene.RenderContext) {
    // identity@4147
    this.absPos.identity();
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    // uploadParams@4043
    ctx.uploadParams();
    var triToDraw = this.numVertsIndices / 3;
    if (0 > triToDraw) {
      triToDraw = 0;
    }
    // renderIndexed@2537
    renderIndexed(ctx.engine, this.dprim.buffer, this.dprim.indexes, 0, triToDraw);
  }
}

class hrt.prefab.l3d.Trails extends hrt.prefab.Object3D {
  var startWidth: Float;
  var endWidth: Float;
  var lifetime: Float;
  var orientation: other;
  var useScale: Bool;
  var useMagnification: Bool;
  var magnificationRefDist: Float;
  var useMinify: Bool;
  var magnificationMaxDist: Float;
  var minSpeed: Float;
  var maxSpeed: Float;
  var uvMode: other;
  var uvStretch: Float;
  var uvRepeat: other;
  var framerate: Float;
  var useColor: Bool;
  var color: Int;
  var constantSpeedX: Float;
  var constantSpeedY: Float;
  var constantSpeedZ: Float;
  var debug: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Trails.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "startWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "endWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "lifetime", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useScale", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useMagnification", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "magnificationRefDist", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useMinify", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "magnificationMaxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "minSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "uvMode", type: PEnum("hrt.prefab.l3d.UVMode")};
      alloc_array([missing expr], 36)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "uvStretch", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "uvRepeat", type: PEnum("hrt.prefab.l3d.UVRepeat")};
      alloc_array([missing expr], 36)[13] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "framerate", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useColor", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedZ", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Trails.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return hrt.prefab.l3d.$Trails.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.Trails, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debug = false;
    this.constantSpeedZ = 0;
    this.constantSpeedY = 0;
    this.constantSpeedX = 0;
    this.color = -1;
    this.useColor = false;
    this.framerate = 30;
    this.uvRepeat = [unknown enum variant];
    this.uvStretch = 1;
    this.uvMode = [unknown enum variant];
    this.maxSpeed = 1000;
    this.minSpeed = 10;
    this.magnificationMaxDist = 1000;
    this.useMinify = true;
    this.magnificationRefDist = 10;
    this.useMagnification = false;
    this.useScale = false;
    this.orientation = [unknown enum variant];
    this.lifetime = 1;
    this.endWidth = 0;
    this.startWidth = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.name = "Trails";
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(data);
    if (data["orientation"] == null) {
      return;
    }
    if (data != null) {
    }
    // isOfType@387
    if (isOfType(data["orientationUpAxisX"], $String)) {
      // alloc_array@333
      // parseFloat@390
      alloc_array([missing expr], 3)[0] = parseFloat(data["orientationUpAxisX"]);
      // parseFloat@390
      alloc_array([missing expr], 3)[1] = parseFloat(data["orientationUpAxisY"]);
      // parseFloat@390
      alloc_array([missing expr], 3)[2] = parseFloat(data["orientationUpAxisZ"]);
      // <none>@334
      // alloc@626
      // createEnumIndex@16371
      this.orientation = createEnumIndex(hrt.prefab.l3d.$TrailOrientation, data["orientation"], alloc(<none>(alloc_array([missing expr], 3)), true));
    } else {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = data["orientationUpAxisX"];
      alloc_array([missing expr], 3)[1] = data["orientationUpAxisY"];
      alloc_array([missing expr], 3)[2] = data["orientationUpAxisZ"];
      // <none>@334
      // alloc@626
      // createEnumIndex@16371
      this.orientation = createEnumIndex(hrt.prefab.l3d.$TrailOrientation, data["orientation"], alloc(<none>(alloc_array([missing expr], 3)), true));
    }
    // createEnumIndex@16371
    this.orientation = createEnumIndex(hrt.prefab.l3d.$TrailOrientation, data["orientation"], null);
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(data);
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    switch (this.orientation.constructorIndex) {
      case 0:
      case 1:
        var x = this.orientation.0;
        var y = this.orientation.1;
        var z = this.orientation.2;
        obj.orientation = this.orientation.constructorIndex;
        obj.orientationUpAxisX = x;
        obj.orientationUpAxisY = y;
        obj.orientationUpAxisZ = z;
      case 2:
        x = this.orientation.0;
        y = this.orientation.1;
        z = this.orientation.2;
        obj.orientation = this.orientation.constructorIndex;
        obj.orientationUpAxisX = x;
        obj.orientationUpAxisY = y;
        obj.orientationUpAxisZ = z;
    }
    return obj;
  }

  function create(numTrails: h3d.scene.Object, _: Int): hrt.prefab.l3d.TrailObj {
    var tr = new hrt.prefab.l3d.TrailObj@2309(this, parent, numTrails);
    // applyTransform@4866
    this.applyTransform();
    tr.name = this.name;
    // updateShader@6240
    tr.updateShader();
    return tr;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    // create@6215
    return this.create(parent3d, 1);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(props);
    var trailObj = this.local3d;
    if (props == "uvRepeat") {
      // updateShader@6240
      trailObj.updateShader();
    }
    if (props == "uvMode") {
      // reset@6239
      trailObj.reset();
    }
    if (props == "lifetime") {
    }
    this.lifetime = this.lifetime;
    // init@6233
    trailObj.init();
    if (props == "framerate") {
      // init@6233
      trailObj.init();
    }
    if (props == "useColor") {
      // init@6233
      trailObj.init();
      // updateShader@6240
      trailObj.updateShader();
    }
    trailObj.constantSpeedX = this.constantSpeedX;
    trailObj.constantSpeedY = this.constantSpeedY;
    trailObj.constantSpeedZ = this.constantSpeedZ;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Camera";
    // <none>@334
    var orientStr = <none>(alloc_array([missing expr], 1));
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var orientX = allocF64(alloc_bytes(8), 1);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var orientY = allocF64(alloc_bytes(8), 1);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var orientZ = allocF64(alloc_bytes(8), 1);
    // closure capture
    <construct0>().0 = orientStr;
    // closure capture
    <construct0>().1 = orientX;
    // closure capture
    <construct0>().2 = orientY;
    // closure capture
    <construct0>().3 = orientZ;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@33589
    var updateOrient = (_: other) -> {
      switch (reg0.4.orientation.constructorIndex) {
        default:
          if (reg0.0.length <= 0) {
            // __expand@84
            reg0.0.__expand(0);
          }
          reg0.0.array[0] = "Camera";
        case 1:
          var x = reg0.4.orientation.0;
          var y = reg0.4.orientation.1;
          var z = reg0.4.orientation.2;
          if (reg0.0.length <= 0) {
            // __expand@84
            reg0.0.__expand(0);
          }
          reg0.0.array[0] = "Custom Up";
          if (reg0.1.length <= 0) {
            // __expand@196
            reg0.1.__expand(0);
          }
          reg0.1.bytes[0 << 3] = x;
          if (reg0.2.length <= 0) {
            // __expand@196
            reg0.2.__expand(0);
          }
          reg0.2.bytes[0 << 3] = y;
          if (reg0.3.length <= 0) {
            // __expand@196
            reg0.3.__expand(0);
          }
          reg0.3.bytes[0 << 3] = z;
        case 2:
          x = reg0.4.orientation.0;
          y = reg0.4.orientation.1;
          z = reg0.4.orientation.2;
          if (reg0.0.length <= 0) {
            // __expand@84
            reg0.0.__expand(0);
          }
          reg0.0.array[0] = "Custom Right";
          if (reg0.1.length <= 0) {
            // __expand@196
            reg0.1.__expand(0);
          }
          reg0.1.bytes[0 << 3] = x;
          if (reg0.2.length <= 0) {
            // __expand@196
            reg0.2.__expand(0);
          }
          reg0.2.bytes[0 << 3] = y;
          if (reg0.3.length <= 0) {
            // __expand@196
            reg0.3.__expand(0);
          }
          reg0.3.bytes[0 << 3] = z;
      }
    };
    updateOrient();
    // closure capture
    <construct0>().0 = orientStr;
    // closure capture
    <construct0>().1 = orientX;
    // closure capture
    <construct0>().2 = orientY;
    // closure capture
    <construct0>().3 = orientZ;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@33590
    var onOrientValueChange = (b: other, _: Bool) -> {
      if (b.0.length <= 0) {
      }
      if (b.0.array[0] == "Camera") {
        b.4.orientation = [unknown enum variant];
      }
      if (b.0.length <= 0) {
      }
      if (b.0.array[0] == "Custom Up") {
        if (b.1.length <= 0) {
        }
        if (b.2.length <= 0) {
        }
        if (b.3.length <= 0) {
        }
        b.4.orientation = Up(b.1.bytes[0 << 3], b.2.bytes[0 << 3], b.3.bytes[0 << 3]);
      }
      if (b.0.length <= 0) {
      }
      if (b.0.array[0] == "Custom Right") {
        if (b.1.length <= 0) {
        }
        if (b.2.length <= 0) {
        }
        if (b.3.length <= 0) {
        }
        b.4.orientation = Right(b.1.bytes[0 << 3], b.2.bytes[0 << 3], b.3.bytes[0 << 3]);
      }
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = onOrientValueChange;
    // closure : <none>@33591
    var onOrientTypeChange = (b: other, _: Bool) -> {
      b.1(reg1);
      // rebuildInspector@13383
      b.0.rebuildInspector();
    };
    // closure : <none>@33592
    var onResetTrail = this.<none>;
    var debugTxt = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Trail Properties");
    element = new hide.kit.Range@16892(element, "framerate", 1, 60);
    element = new hide.kit.Range@16892("Framerate");
    element.fieldName = "framerate";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33593
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.framerate = temp.1.get_value();
    };
    // closure : <none>@33594
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "lifetime", 0, 1);
    element = new hide.kit.Range@16892("Lifetime");
    element.fieldName = "lifetime";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33595
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lifetime = temp.1.get_value();
    };
    // closure : <none>@33596
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Width");
    element.label = "Width";
    element = new hide.kit.Range@16892(element, "startWidth", 0, 10);
    element = new hide.kit.Range@16892("Start");
    element.fieldName = "startWidth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33597
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.startWidth = temp.1.get_value();
    };
    // closure : <none>@33598
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "endWidth", 0, 10);
    element = new hide.kit.Range@16892("End");
    element.fieldName = "endWidth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33599
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.endWidth = temp.1.get_value();
    };
    // closure : <none>@33600
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Speed");
    element.label = "Speed";
    element = new hide.kit.Range@16892(element, "minSpeed", 0, 1000);
    element = new hide.kit.Range@16892("Min");
    element.fieldName = "minSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33601
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minSpeed = temp.1.get_value();
    };
    // closure : <none>@33602
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxSpeed", 0, 1000);
    element = new hide.kit.Range@16892("Max");
    element.fieldName = "maxSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33603
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxSpeed = temp.1.get_value();
    };
    // closure : <none>@33604
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "useScale");
    // set_label@24711
    element.fieldName = "useScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33605
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useScale = temp.1.get_value();
    };
    // closure : <none>@33606
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "useColor");
    // set_label@24711
    element.fieldName = "useColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33607
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useColor = temp.1.get_value();
    };
    // closure : <none>@33608
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "color");
    element.alpha = true;
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33609
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@33610
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    alloc_array([missing expr], 1)[0] = "Camera";
    alloc_array([missing expr], 1)[1] = "Custom Up";
    alloc_array([missing expr], 1)[2] = "Custom Right";
    element = new hide.kit.Select@16446(element, "orientStr", [missing expr]);
    // set_label@24711
    element.onValueChange = onOrientTypeChange;
    element.fieldName = "orientStr";
    if (orientStr.length <= 0) {
    }
    // set_value@24714
    // closure capture
    <construct0>().0 = orientStr;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33611
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      if (temp.0.length <= 0) {
        // __expand@84
        temp.0.__expand(0);
      }
      temp.0.array[0] = temp.1.get_value();
    };
    // closure : <none>@33612
    element.getFieldValue = orientStr.<none>;
    if (this.orientation != [unknown enum variant]) {
      element = new hide.kit.Line@16459(element, "#Line:8");
      element = new hide.kit.Slider@16839(element, "orientX");
      // set_label@24711
      element.onValueChange = onOrientValueChange;
      element.fieldName = "orientX";
      if (orientX.length <= 0) {
      }
      // set_value@24714
      // closure capture
      <construct0>().0 = orientX;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33613
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        if (temp.0.length <= 0) {
          // __expand@196
          temp.0.__expand(0);
        }
        temp.0.bytes[0 << 3] = temp.1.get_value();
      };
      // closure : <none>@33614
      if (orientX.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = orientX.<none>.<none>;
      element = new hide.kit.Slider@16839(element, "orientY");
      // set_label@24711
      element.onValueChange = onOrientValueChange;
      element.fieldName = "orientY";
      if (orientY.length <= 0) {
      }
      // set_value@24714
      // closure capture
      <construct0>().0 = orientY;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33615
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        if (temp.0.length <= 0) {
          // __expand@196
          temp.0.__expand(0);
        }
        temp.0.bytes[0 << 3] = temp.1.get_value();
      };
      // closure : <none>@33616
      if (orientY.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = orientY.<none>.<none>;
      element = new hide.kit.Slider@16839(element, "orientZ");
      // set_label@24711
      element.onValueChange = onOrientValueChange;
      element.fieldName = "orientZ";
      if (orientZ.length <= 0) {
      }
      // set_value@24714
      // closure capture
      <construct0>().0 = orientZ;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33617
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        if (temp.0.length <= 0) {
          // __expand@196
          temp.0.__expand(0);
        }
        temp.0.bytes[0 << 3] = temp.1.get_value();
      };
      // closure : <none>@33618
      if (orientZ.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = orientZ.<none>.<none>;
    }
    element = new hide.kit.Line@16459(element, "Constant Speed");
    element.label = "Constant Speed";
    element = new hide.kit.Slider@16839(element, "constantSpeedX");
    // set_label@24711
    element.fieldName = "constantSpeedX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33619
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.constantSpeedX = temp.1.get_value();
    };
    // closure : <none>@33620
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "constantSpeedY");
    // set_label@24711
    element.fieldName = "constantSpeedY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33621
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.constantSpeedY = temp.1.get_value();
    };
    // closure : <none>@33622
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "constantSpeedZ");
    // set_label@24711
    element.fieldName = "constantSpeedZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33623
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.constantSpeedZ = temp.1.get_value();
    };
    // closure : <none>@33624
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Magnification");
    element = new hide.kit.Checkbox@16484(element, "useMagnification");
    // set_label@24711
    element.fieldName = "useMagnification";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33625
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useMagnification = temp.1.get_value();
    };
    // closure : <none>@33626
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "magnificationRefDist", 1, 100);
    element = new hide.kit.Range@16892("Ref Distance");
    element.fieldName = "magnificationRefDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33627
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.magnificationRefDist = temp.1.get_value();
    };
    // closure : <none>@33628
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "useMinify");
    // set_label@24711
    element.fieldName = "useMinify";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33629
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useMinify = temp.1.get_value();
    };
    // closure : <none>@33630
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "magnificationMaxDist", 100, 1000);
    element = new hide.kit.Range@16892("Max Distance");
    element.fieldName = "magnificationMaxDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33631
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.magnificationMaxDist = temp.1.get_value();
    };
    // closure : <none>@33632
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "UV");
    element = new hide.kit.Select@16446(element, "uvMode", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = {label: "EStretch", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[1] = {label: "ETile Fixed", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[2] = {label: "ETile Follow", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[3] = {label: "ELifetime", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 4)));
    }
    element.fieldName = "uvMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33633
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.uvMode = temp.1.get_value();
    };
    // closure : <none>@33634
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "uvRepeat", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = {label: "EMod", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[1] = {label: "EMirror", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[2] = {label: "EClamp", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[3] = {label: "ENone", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 4)));
    }
    element.fieldName = "uvRepeat";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33635
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.uvRepeat = temp.1.get_value();
    };
    // closure : <none>@33636
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "uvStretch", 0, 5);
    element = new hide.kit.Range@16892("UV Scale");
    element.fieldName = "uvStretch";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33637
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.uvStretch = temp.1.get_value();
    };
    // closure : <none>@33638
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "debug");
    // set_label@24711
    // closure : <none>@33639
    element.onValueChange = ctx.<none>;
    element.fieldName = "debug";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33640
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debug = temp.1.get_value();
    };
    // closure : <none>@33641
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    if (this.debug) {
      element = new hide.kit.Button@16460(element, "#Button:1", "Reset Trail");
      element.onClick = onResetTrail;
    }
    if (this.debug) {
      debugTxt = new hide.kit.Text@24889(element, "debugTxt", "");
    }
    var _ = true;
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = debugTxt;
    // closure : <none>@33642
    // quickTool@13405
    var tl = ctx.quickTool(null, null, (dt: other, _: Float) -> {
      if (dt.0.debug) {
        if (dt.1 != null) {
          var str = "";
          var trailObj = dt.0.local3d;
          while (trailObj.numTrails > 0) {
            var i = 0;
            i++;
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // ftos@618
            // __alloc__@16
            // __add__@21
            // __add__@21
            // __add__@21
            str = str + " trail[" + i + "].len = " + __alloc__(ftos(trailObj.trails[reg12].totalLength, reg12), reg12) + "
";
          }
          // set_content@31077
        }
      }
    });
    // enter@13407
    tl.enter();
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["startWidth"] != null) {
    }
    this.startWidth = 1;
    if (obj["endWidth"] != null) {
    }
    this.endWidth = 0;
    if (obj["lifetime"] != null) {
    }
    this.lifetime = 1;
    if (obj["useScale"] != null) {
    }
    if (obj["useScale"]) {
    }
    this.useScale = false;
    if (obj["useMagnification"] != null) {
    }
    if (obj["useMagnification"]) {
    }
    this.useMagnification = false;
    if (obj["magnificationRefDist"] != null) {
    }
    this.magnificationRefDist = 10;
    if (obj["useMinify"] != null) {
    }
    this.useMinify = true;
    if (obj["magnificationMaxDist"] != null) {
    }
    this.magnificationMaxDist = 1000;
    if (obj["minSpeed"] != null) {
    }
    this.minSpeed = 10;
    if (obj["maxSpeed"] != null) {
    }
    this.maxSpeed = 1000;
    // isOfType@387
    if (!isOfType(obj["uvMode"], $String)) {
    }
    if (obj["uvMode"] == null) {
      // enumOrNullByName@31754
    }
    this.uvMode = obj["uvMode"];
    if (obj["uvStretch"] != null) {
    }
    this.uvStretch = 1;
    // isOfType@387
    if (!isOfType(obj["uvRepeat"], $String)) {
    }
    if (obj["uvRepeat"] == null) {
      // enumOrNullByName@31754
    }
    this.uvRepeat = obj["uvRepeat"];
    if (obj["framerate"] != null) {
    }
    this.framerate = 30;
    if (obj["useColor"] != null) {
    }
    if (obj["useColor"]) {
    }
    this.useColor = false;
    if (obj["color"] != null) {
    }
    this.color = -1;
    if (obj["constantSpeedX"] != null) {
    }
    this.constantSpeedX = 0;
    if (obj["constantSpeedY"] != null) {
    }
    this.constantSpeedY = 0;
    if (obj["constantSpeedZ"] != null) {
    }
    this.constantSpeedZ = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.startWidth = obj.startWidth;
    this.endWidth = obj.endWidth;
    this.lifetime = obj.lifetime;
    this.orientation = obj.orientation;
    this.useScale = obj.useScale;
    this.useMagnification = obj.useMagnification;
    this.magnificationRefDist = obj.magnificationRefDist;
    this.useMinify = obj.useMinify;
    this.magnificationMaxDist = obj.magnificationMaxDist;
    this.minSpeed = obj.minSpeed;
    this.maxSpeed = obj.maxSpeed;
    this.uvMode = obj.uvMode;
    this.uvStretch = obj.uvStretch;
    this.uvRepeat = obj.uvRepeat;
    this.framerate = obj.framerate;
    this.useColor = obj.useColor;
    this.color = obj.color;
    this.constantSpeedX = obj.constantSpeedX;
    this.constantSpeedY = obj.constantSpeedY;
    this.constantSpeedZ = obj.constantSpeedZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.startWidth != 1) {
      obj["startWidth"] = this.startWidth;
    }
    if (this.endWidth != 0) {
      obj["endWidth"] = this.endWidth;
    }
    if (this.lifetime != 1) {
      obj["lifetime"] = this.lifetime;
    }
    if (this.useScale != false) {
      obj["useScale"] = this.useScale;
    }
    if (this.useMagnification != false) {
      obj["useMagnification"] = this.useMagnification;
    }
    if (this.magnificationRefDist != 10) {
      obj["magnificationRefDist"] = this.magnificationRefDist;
    }
    if (this.useMinify != true) {
      obj["useMinify"] = this.useMinify;
    }
    if (this.magnificationMaxDist != 1000) {
      obj["magnificationMaxDist"] = this.magnificationMaxDist;
    }
    if (this.minSpeed != 10) {
      obj["minSpeed"] = this.minSpeed;
    }
    if (this.maxSpeed != 1000) {
      obj["maxSpeed"] = this.maxSpeed;
    }
    if (this.uvMode != [unknown enum variant]) {
      // enumConstructor@16378
      obj["uvMode"] = enumConstructor(this.uvMode);
    }
    if (this.uvStretch != 1) {
      obj["uvStretch"] = this.uvStretch;
    }
    if (this.uvRepeat != [unknown enum variant]) {
      // enumConstructor@16378
      obj["uvRepeat"] = enumConstructor(this.uvRepeat);
    }
    if (this.framerate != 30) {
      obj["framerate"] = this.framerate;
    }
    if (this.useColor != false) {
      obj["useColor"] = this.useColor;
    }
    if (this.color != -1) {
      obj["color"] = this.color;
    }
    if (this.constantSpeedX != 0) {
      obj["constantSpeedX"] = this.constantSpeedX;
    }
    if (this.constantSpeedY != 0) {
      obj["constantSpeedY"] = this.constantSpeedY;
    }
    if (this.constantSpeedZ != 0) {
      obj["constantSpeedZ"] = this.constantSpeedZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.debug = false;
  }
}

static function <none>(_: Function): other {
  return reg0();
}

static function <none>(_: other) {
  switch (reg0.4.orientation.constructorIndex) {
    default:
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = "Camera";
    case 1:
      var x = reg0.4.orientation.0;
      var y = reg0.4.orientation.1;
      var z = reg0.4.orientation.2;
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = "Custom Up";
      if (reg0.1.length <= 0) {
        // __expand@196
        reg0.1.__expand(0);
      }
      reg0.1.bytes[0 << 3] = x;
      if (reg0.2.length <= 0) {
        // __expand@196
        reg0.2.__expand(0);
      }
      reg0.2.bytes[0 << 3] = y;
      if (reg0.3.length <= 0) {
        // __expand@196
        reg0.3.__expand(0);
      }
      reg0.3.bytes[0 << 3] = z;
    case 2:
      x = reg0.4.orientation.0;
      y = reg0.4.orientation.1;
      z = reg0.4.orientation.2;
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = "Custom Right";
      if (reg0.1.length <= 0) {
        // __expand@196
        reg0.1.__expand(0);
      }
      reg0.1.bytes[0 << 3] = x;
      if (reg0.2.length <= 0) {
        // __expand@196
        reg0.2.__expand(0);
      }
      reg0.2.bytes[0 << 3] = y;
      if (reg0.3.length <= 0) {
        // __expand@196
        reg0.3.__expand(0);
      }
      reg0.3.bytes[0 << 3] = z;
  }
}

static function <none>(b: other, _: Bool) {
  if (b.0.length <= 0) {
  }
  if (b.0.array[0] == "Camera") {
    b.4.orientation = [unknown enum variant];
  }
  if (b.0.length <= 0) {
  }
  if (b.0.array[0] == "Custom Up") {
    if (b.1.length <= 0) {
    }
    if (b.2.length <= 0) {
    }
    if (b.3.length <= 0) {
    }
    b.4.orientation = Up(b.1.bytes[0 << 3], b.2.bytes[0 << 3], b.3.bytes[0 << 3]);
  }
  if (b.0.length <= 0) {
  }
  if (b.0.array[0] == "Custom Right") {
    if (b.1.length <= 0) {
    }
    if (b.2.length <= 0) {
    }
    if (b.3.length <= 0) {
    }
    b.4.orientation = Right(b.1.bytes[0 << 3], b.2.bytes[0 << 3], b.3.bytes[0 << 3]);
  }
}

static function <none>(b: other, _: Bool) {
  b.1(reg1);
  // rebuildInspector@13383
  b.0.rebuildInspector();
}

static function <none>(_: hrt.prefab.l3d.Trails) {
  var trailObj = reg0.local3d;
  // reset@6239
  trailObj.reset();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.framerate = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.framerate;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lifetime = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.lifetime;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startWidth = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.startWidth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.endWidth = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.endWidth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.minSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.maxSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Bool {
  return reg0.useScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Bool {
  return reg0.useColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@84
    temp.0.__expand(0);
  }
  temp.0.array[0] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayObj): <none> {
  if (reg0.length <= 0) {
  }
  return reg0.array[0];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@196
    temp.0.__expand(0);
  }
  temp.0.bytes[0 << 3] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayBytes_Float): Float {
  if (reg0.length <= 0) {
  }
  return reg0.bytes[0 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@196
    temp.0.__expand(0);
  }
  temp.0.bytes[0 << 3] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayBytes_Float): Float {
  if (reg0.length <= 0) {
  }
  return reg0.bytes[0 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@196
    temp.0.__expand(0);
  }
  temp.0.bytes[0 << 3] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayBytes_Float): Float {
  if (reg0.length <= 0) {
  }
  return reg0.bytes[0 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.constantSpeedX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.constantSpeedX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.constantSpeedY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.constantSpeedY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.constantSpeedZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.constantSpeedZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useMagnification = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Bool {
  return reg0.useMagnification;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.magnificationRefDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.magnificationRefDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useMinify = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Bool {
  return reg0.useMinify;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.magnificationMaxDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.magnificationMaxDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.uvMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): other {
  return reg0.uvMode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.uvRepeat = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): other {
  return reg0.uvRepeat;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.uvStretch = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Float {
  return reg0.uvStretch;
}

static function <none>(b: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  b.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debug = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Trails): Bool {
  return reg0.debug;
}

static function <none>(dt: other, _: Float) {
  if (dt.0.debug) {
    if (dt.1 != null) {
      var str = "";
      var trailObj = dt.0.local3d;
      while (trailObj.numTrails > 0) {
        var i = 0;
        i++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        str = str + " trail[" + i + "].len = " + __alloc__(ftos(trailObj.trails[reg12].totalLength, reg12), reg12) + "
";
      }
      // set_content@31077
    }
  }
}

