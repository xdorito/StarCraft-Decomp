// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$DebugGraphics extends hl.Class {

  dynamic function __constructor__(alwaysDisplay: h3d.scene.Object, _: other) {
    alwaysDisplay = if (alwaysDisplay == null) {
      false;
    } else {
      alwaysDisplay;
    };
    // __constructor__@4519
    __constructor__(this, parent);
    // setPassName@3465
    this.material.passes.setPassName("overlay");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_castShadows@4571
    if (alwaysDisplay) {
      // set_depthTest@3497
      // set_depthWrite@3495
    }
  }
}

class lib.DebugGraphics extends h3d.scene.Graphics {

  static function __constructor__(parent: lib.DebugGraphics, alwaysDisplay: h3d.scene.Object, _: other) {
    alwaysDisplay = if (alwaysDisplay == null) {
      false;
    } else {
      alwaysDisplay;
    };
    // __constructor__@4519
    __constructor__(this, parent);
    // setPassName@3465
    this.material.passes.setPassName("overlay");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_castShadows@4571
    if (alwaysDisplay) {
      // set_depthTest@3497
      // set_depthWrite@3495
    }
  }

  function moveToVec(_: h3d.VectorImpl) {
    // moveTo@4451
    this.moveTo(p.x, p.y, p.z);
  }

  function lineToVec(_: h3d.VectorImpl) {
    // lineTo@4453
    this.lineTo(p.x, p.y, p.z);
  }

  function drawBox(size: h3d.VectorImpl, _: Float) {
    var hs = size / 2;
    // moveTo@4451
    this.moveTo(p.x - hs, p.y - hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y - hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y + hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y + hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y - hs, p.z - hs);
    // moveTo@4451
    this.moveTo(p.x - hs, p.y - hs, p.z + hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y - hs, p.z + hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y + hs, p.z + hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y + hs, p.z + hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y - hs, p.z + hs);
    // moveTo@4451
    this.moveTo(p.x - hs, p.y - hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y - hs, p.z + hs);
    // moveTo@4451
    this.moveTo(p.x + hs, p.y - hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y - hs, p.z + hs);
    // moveTo@4451
    this.moveTo(p.x + hs, p.y + hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x + hs, p.y + hs, p.z + hs);
    // moveTo@4451
    this.moveTo(p.x - hs, p.y + hs, p.z - hs);
    // lineTo@4453
    this.lineTo(p.x - hs, p.y + hs, p.z + hs);
  }

  function drawBounds(_: h3d.col.Bounds) {
    // moveTo@4451
    this.moveTo(b.xMin, b.yMin, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMin, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMax, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMax, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMin, b.zMin);
    // moveTo@4451
    this.moveTo(b.xMin, b.yMin, b.zMax);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMin, b.zMax);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMax, b.zMax);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMax, b.zMax);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMin, b.zMax);
    // moveTo@4451
    this.moveTo(b.xMin, b.yMin, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMin, b.zMax);
    // moveTo@4451
    this.moveTo(b.xMax, b.yMin, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMin, b.zMax);
    // moveTo@4451
    this.moveTo(b.xMax, b.yMax, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMax, b.yMax, b.zMax);
    // moveTo@4451
    this.moveTo(b.xMin, b.yMax, b.zMin);
    // lineTo@4453
    this.lineTo(b.xMin, b.yMax, b.zMax);
  }

  function drawTransformedBounds(m: h3d.col.Bounds, _: h3d.MatrixImpl) {
    var min.x = b.xMin;
    var min.y = b.yMin;
    var min.z = b.zMin;
    var max.x = b.xMax;
    var max.y = b.yMax;
    var max.z = b.zMax;
    var p0.x = min.x * m._11 + min.y * m._21 + min.z * m._31 + m._41;
    var p0.y = min.x * m._12 + min.y * m._22 + min.z * m._32 + m._42;
    var p0.z = min.x * m._13 + min.y * m._23 + min.z * m._33 + m._43;
    var p1.x = max.x * m._11 + min.y * m._21 + min.z * m._31 + m._41;
    var p1.y = max.x * m._12 + min.y * m._22 + min.z * m._32 + m._42;
    var p1.z = max.x * m._13 + min.y * m._23 + min.z * m._33 + m._43;
    var p2.x = max.x * m._11 + max.y * m._21 + min.z * m._31 + m._41;
    var p2.y = max.x * m._12 + max.y * m._22 + min.z * m._32 + m._42;
    var p2.z = max.x * m._13 + max.y * m._23 + min.z * m._33 + m._43;
    var p3.x = min.x * m._11 + max.y * m._21 + min.z * m._31 + m._41;
    var p3.y = min.x * m._12 + max.y * m._22 + min.z * m._32 + m._42;
    var p3.z = min.x * m._13 + max.y * m._23 + min.z * m._33 + m._43;
    var p4.x = min.x * m._11 + min.y * m._21 + max.z * m._31 + m._41;
    var p4.y = min.x * m._12 + min.y * m._22 + max.z * m._32 + m._42;
    var p4.z = min.x * m._13 + min.y * m._23 + max.z * m._33 + m._43;
    var p5.x = max.x * m._11 + min.y * m._21 + max.z * m._31 + m._41;
    var p5.y = max.x * m._12 + min.y * m._22 + max.z * m._32 + m._42;
    var p5.z = max.x * m._13 + min.y * m._23 + max.z * m._33 + m._43;
    var p6.x = max.x * m._11 + max.y * m._21 + max.z * m._31 + m._41;
    var p6.y = max.x * m._12 + max.y * m._22 + max.z * m._32 + m._42;
    var p6.z = max.x * m._13 + max.y * m._23 + max.z * m._33 + m._43;
    var p7.x = min.x * m._11 + max.y * m._21 + max.z * m._31 + m._41;
    var p7.y = min.x * m._12 + max.y * m._22 + max.z * m._32 + m._42;
    var p7.z = min.x * m._13 + max.y * m._23 + max.z * m._33 + m._43;
    // moveTo@4451
    this.moveTo(p0.x, p0.y, p0.z);
    // lineTo@4453
    this.lineTo(p1.x, p1.y, p1.z);
    // lineTo@4453
    this.lineTo(p2.x, p2.y, p2.z);
    // lineTo@4453
    this.lineTo(p3.x, p3.y, p3.z);
    // lineTo@4453
    this.lineTo(p0.x, p0.y, p0.z);
    // moveTo@4451
    this.moveTo(p4.x, p4.y, p4.z);
    // lineTo@4453
    this.lineTo(p5.x, p5.y, p5.z);
    // lineTo@4453
    this.lineTo(p6.x, p6.y, p6.z);
    // lineTo@4453
    this.lineTo(p7.x, p7.y, p7.z);
    // lineTo@4453
    this.lineTo(p4.x, p4.y, p4.z);
    // moveTo@4451
    this.moveTo(p0.x, p0.y, p0.z);
    // lineTo@4453
    this.lineTo(p4.x, p4.y, p4.z);
    // moveTo@4451
    this.moveTo(p1.x, p1.y, p1.z);
    // lineTo@4453
    this.lineTo(p5.x, p5.y, p5.z);
    // moveTo@4451
    this.moveTo(p2.x, p2.y, p2.z);
    // lineTo@4453
    this.lineTo(p6.x, p6.y, p6.z);
    // moveTo@4451
    this.moveTo(p3.x, p3.y, p3.z);
    // lineTo@4453
    this.lineTo(p7.x, p7.y, p7.z);
  }

  function drawXAxis(_: Float) {
    // moveTo@4451
    this.moveTo(0, 0, 0);
    // lineTo@4453
    this.lineTo(size, 0, 0);
  }

  function drawYAxis(_: Float) {
    // moveTo@4451
    this.moveTo(0, 0, 0);
    // lineTo@4453
    this.lineTo(0, size, 0);
  }

  function drawZAxis(_: Float) {
    // moveTo@4451
    this.moveTo(0, 0, 0);
    // lineTo@4453
    this.lineTo(0, 0, size);
  }

  function drawSphere(radius: h3d.VectorImpl, precision: Float, _: other) {
    precision = if (precision == null) {
      3;
    } else {
      precision;
    };
    precision = precision * 4;
    // moveTo@4451
    this.moveTo(p.x, p.y + radius, p.z);
    while (precision + 1 > 1) {
      var i = 1;
      i++;
      var a = i / precision * 3.141592653589793 * 2;
      // math_cos@16700
      // math_sin@16701
      // lineTo@4453
      this.lineTo(p.x, p.y + math_cos(a) * radius, p.z + math_sin(a) * radius);
    }
    // moveTo@4451
    this.moveTo(p.x + radius, p.y, p.z);
    while (precision + 1 > 1) {
      i = 1;
      i++;
      a = i / precision * 3.141592653589793 * 2;
      // math_cos@16700
      // math_sin@16701
      // lineTo@4453
      this.lineTo(p.x + math_cos(a) * radius, p.y, p.z + math_sin(a) * radius);
    }
    while (precision + 1 > 1) {
      i = 1;
      i++;
      a = i / precision * 3.141592653589793 * 2;
      // math_cos@16700
      // math_sin@16701
      // lineTo@4453
      this.lineTo(p.x + math_cos(a) * radius, p.y + math_sin(a) * radius, p.z);
    }
  }

  function drawGrid(normal: h3d.VectorImpl, size: h3d.VectorImpl, _: Float) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(normal, null);
    // toMatrix@4363
    var m = q.toMatrix(null);
    m._41 = pos.x;
    m._42 = pos.y;
    m._43 = pos.z;
    m._11 = m._11 * size;
    m._12 = m._12 * size;
    m._13 = m._13 * size;
    m._21 = m._21 * size;
    m._22 = m._22 * size;
    m._23 = m._23 * size;
    m._31 = m._31 * size;
    m._32 = m._32 * size;
    m._33 = m._33 * size;
    while (11 > 0) {
      var i = 0;
      i++;
      var p0 = new h3d.VectorImpl@664(0, -0.5, i / 10 - 0.5);
      p0.x = p0.x * m._11 + p0.y * m._21 + p0.z * m._31 + m._41;
      p0.y = p0.x * m._12 + p0.y * m._22 + p0.z * m._32 + m._42;
      p0.z = p0.x * m._13 + p0.y * m._23 + p0.z * m._33 + m._43;
      var p1 = new h3d.VectorImpl@664(0, 0.5, i / 10 - 0.5);
      p1.x = p1.x * m._11 + p1.y * m._21 + p1.z * m._31 + m._41;
      p1.y = p1.x * m._12 + p1.y * m._22 + p1.z * m._32 + m._42;
      p1.z = p1.x * m._13 + p1.y * m._23 + p1.z * m._33 + m._43;
      // moveToVec@12651
      this.moveToVec(p0);
      // lineToVec@12652
      this.lineToVec(p1);
      var p2 = new h3d.VectorImpl@664(0, i / 10 - 0.5, -0.5);
      p2.x = p2.x * m._11 + p2.y * m._21 + p2.z * m._31 + m._41;
      p2.y = p2.x * m._12 + p2.y * m._22 + p2.z * m._32 + m._42;
      p2.z = p2.x * m._13 + p2.y * m._23 + p2.z * m._33 + m._43;
      var p3 = new h3d.VectorImpl@664(0, i / 10 - 0.5, 0.5);
      p3.x = p3.x * m._11 + p3.y * m._21 + p3.z * m._31 + m._41;
      p3.y = p3.x * m._12 + p3.y * m._22 + p3.z * m._32 + m._42;
      p3.z = p3.x * m._13 + p3.y * m._23 + p3.z * m._33 + m._43;
      // moveToVec@12651
      this.moveToVec(p2);
      // lineToVec@12652
      this.lineToVec(p3);
    }
  }

  function drawCircle(normal: h3d.VectorImpl, radius: h3d.VectorImpl, precision: Float, _: other) {
    precision = if (precision == null) {
      3;
    } else {
      precision;
    };
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(normal, null);
    // toMatrix@4363
    var m = q.toMatrix(null);
    m._41 = pos.x;
    m._42 = pos.y;
    m._43 = pos.z;
    m._11 = m._11 * radius;
    m._12 = m._12 * radius;
    m._13 = m._13 * radius;
    m._21 = m._21 * radius;
    m._22 = m._22 * radius;
    m._23 = m._23 * radius;
    m._31 = m._31 * radius;
    m._32 = m._32 * radius;
    m._33 = m._33 * radius;
    precision = precision * 4;
    var p = new h3d.VectorImpl@664(0, 1, 0);
    p.x = p.x * m._11 + p.y * m._21 + p.z * m._31 + m._41;
    p.y = p.x * m._12 + p.y * m._22 + p.z * m._32 + m._42;
    p.z = p.x * m._13 + p.y * m._23 + p.z * m._33 + m._43;
    // moveToVec@12651
    this.moveToVec(p);
    while (precision + 1 > 1) {
      var i = 1;
      i++;
      var a = i / precision * 3.141592653589793 * 2;
      p = new h3d.VectorImpl@664(0, p.x * m._13 + p.y * m._23 + p.z * m._33 + m._43, m._43);
      p.x = p.x * m._11 + p.y * m._21 + p.z * m._31 + m._41;
      p.y = p.x * m._12 + p.y * m._22 + p.z * m._32 + m._42;
      p.z = p.x * m._13 + p.y * m._23 + p.z * m._33 + m._43;
      // lineToVec@12652
      this.lineToVec(p);
    }
  }

  function drawVector(vec: h3d.VectorImpl, headScale: h3d.VectorImpl, _: other) {
    headScale = if (headScale == null) {
      3;
    } else {
      headScale;
    };
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(vec.x * 1 / 0.00000000000000000001, vec.y * 1 / 0.00000000000000000001, vec.z * 1 / 0.00000000000000000001), null);
    // toMatrix@4363
    var m = q.toMatrix(null);
    m._41 = pos.x;
    m._42 = pos.y;
    m._43 = pos.z;
    // moveToVec@12651
    this.moveToVec(pos);
    // lineToVec@12652
    this.lineToVec(new h3d.VectorImpl@664(pos.x + vec.x, pos.y + vec.y, pos.z + vec.z));
    // math_sqrt@15808
    var l = math_sqrt(vec.x * vec.x + vec.y * vec.y + vec.z * vec.z);
    var p1 = new h3d.VectorImpl@664(l, 0, 0.5 * headScale);
    p1.x = p1.x * m._11 + p1.y * m._21 + p1.z * m._31 + m._41;
    p1.y = p1.x * m._12 + p1.y * m._22 + p1.z * m._32 + m._42;
    p1.z = p1.x * m._13 + p1.y * m._23 + p1.z * m._33 + m._43;
    var p2 = new h3d.VectorImpl@664(reg21, 3.665 * 0.5 * headScale, 3.665 * 0.5 * headScale);
    p2.x = p2.x * m._11 + p2.y * m._21 + p2.z * m._31 + m._41;
    p2.y = p2.x * m._12 + p2.y * m._22 + p2.z * m._32 + m._42;
    p2.z = p2.x * m._13 + p2.y * m._23 + p2.z * m._33 + m._43;
    var p3 = new h3d.VectorImpl@664(reg24, 5.76 * 0.5 * headScale, 5.76 * 0.5 * headScale);
    p3.x = p3.x * m._11 + p3.y * m._21 + p3.z * m._31 + m._41;
    p3.y = p3.x * m._12 + p3.y * m._22 + p3.z * m._32 + m._42;
    p3.z = p3.x * m._13 + p3.y * m._23 + p3.z * m._33 + m._43;
    var p4 = new h3d.VectorImpl@664(reg28 + headScale, 0, 0);
    p4.x = p4.x * m._11 + p4.y * m._21 + p4.z * m._31 + m._41;
    p4.y = p4.x * m._12 + p4.y * m._22 + p4.z * m._32 + m._42;
    p4.z = p4.x * m._13 + p4.y * m._23 + p4.z * m._33 + m._43;
    // moveToVec@12651
    this.moveToVec(p1);
    // lineToVec@12652
    this.lineToVec(p2);
    // lineToVec@12652
    this.lineToVec(p3);
    // lineToVec@12652
    this.lineToVec(p1);
    // moveToVec@12651
    this.moveToVec(p4);
    // lineToVec@12652
    this.lineToVec(p1);
    // moveToVec@12651
    this.moveToVec(p4);
    // lineToVec@12652
    this.lineToVec(p2);
    // moveToVec@12651
    this.moveToVec(p4);
    // lineToVec@12652
    this.lineToVec(p3);
  }
}

