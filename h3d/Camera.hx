// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$Camera extends hl.Class {
  var invMask: Int;
  var invCamMask: Int;
  var invProjMask: Int;
  var directionsMask: Int;

  dynamic function __constructor__(zoom: other, screenRatio: other, zNear: other, zFar: other, rightHanded: other, _: other) {
    fovY = if (fovY == null) {
      25;
    } else {
      fovY;
    };
    zoom = if (zoom == null) {
      1;
    } else {
      zoom;
    };
    screenRatio = if (screenRatio == null) {
      1.333333;
    } else {
      screenRatio;
    };
    zNear = if (zNear == null) {
      0.02;
    } else {
      zNear;
    };
    zFar = if (zFar == null) {
      4000;
    } else {
      zFar;
    };
    rightHanded = if (rightHanded == null) {
      false;
    } else {
      rightHanded;
    };
    this.initFlag = 0;
    this.reverseDepth = false;
    this.jitterOffsetY = 0;
    this.jitterOffsetX = 0;
    this.viewY = 0;
    this.viewX = 0;
    this.fovY = fovY;
    this.zoom = zoom;
    this.screenRatio = screenRatio;
    this.zNear = zNear;
    this.zFar = zFar;
    this.rightHanded = rightHanded;
    this.pos = new h3d.VectorImpl@664(2, 3, 4);
    this.up = new h3d.VectorImpl@664(0, 0, 1);
    this.target = new h3d.VectorImpl@664(0, 0, 0);
    this.m = new h3d.MatrixImpl@649();
    this.mcam = new h3d.MatrixImpl@649();
    this.mproj = new h3d.MatrixImpl@649();
    this.frustum = new h3d.col.Frustum@695(null);
    // update@4123
    this.update();
  }
}

class h3d.Camera {
  var zoom: Float;
  var screenRatio: Float;
  var fovY: Float;
  var zNear: Float;
  var zFar: Float;
  var orthoBounds: h3d.col.Bounds;
  var rightHanded: Bool;
  var mproj: h3d.MatrixImpl;
  var mcam: h3d.MatrixImpl;
  var m: h3d.MatrixImpl;
  var pos: h3d.VectorImpl;
  var up: h3d.VectorImpl;
  var target: h3d.VectorImpl;
  var viewX: Float;
  var viewY: Float;
  var follow: other;
  var frustum: h3d.col.Frustum;
  var jitterOffsetX: Float;
  var jitterOffsetY: Float;
  var reverseDepth: Bool;
  var minv: h3d.MatrixImpl;
  var mcamInv: h3d.MatrixImpl;
  var mprojInv: h3d.MatrixImpl;
  var directions: h3d.MatrixImpl;
  var initFlag: Int;
  static var invMask: Int;
  static var invCamMask: Int;
  static var invProjMask: Int;
  static var directionsMask: Int;

  static function __constructor__(fovY: h3d.Camera, zoom: other, screenRatio: other, zNear: other, zFar: other, rightHanded: other, _: other) {
    fovY = if (fovY == null) {
      25;
    } else {
      fovY;
    };
    zoom = if (zoom == null) {
      1;
    } else {
      zoom;
    };
    screenRatio = if (screenRatio == null) {
      1.333333;
    } else {
      screenRatio;
    };
    zNear = if (zNear == null) {
      0.02;
    } else {
      zNear;
    };
    zFar = if (zFar == null) {
      4000;
    } else {
      zFar;
    };
    rightHanded = if (rightHanded == null) {
      false;
    } else {
      rightHanded;
    };
    this.initFlag = 0;
    this.reverseDepth = false;
    this.jitterOffsetY = 0;
    this.jitterOffsetX = 0;
    this.viewY = 0;
    this.viewX = 0;
    this.fovY = fovY;
    this.zoom = zoom;
    this.screenRatio = screenRatio;
    this.zNear = zNear;
    this.zFar = zFar;
    this.rightHanded = rightHanded;
    this.pos = new h3d.VectorImpl@664(2, 3, 4);
    this.up = new h3d.VectorImpl@664(0, 0, 1);
    this.target = new h3d.VectorImpl@664(0, 0, 0);
    this.m = new h3d.MatrixImpl@649();
    this.mcam = new h3d.MatrixImpl@649();
    this.mproj = new h3d.MatrixImpl@649();
    this.frustum = new h3d.col.Frustum@695(null);
    // update@4123
    this.update();
  }

  function isInit(_: Int): Bool {
    if (this.initFlag && mask == 0) {
    }
    return false;
  }

  function markInit(_: Int) {
    this.initFlag = this.initFlag || mask;
  }

  function setFovX(withRatio: Float, _: Float) {
    var degToRad = $Math.PI / 180;
    // math_tan@16703
    // math_atan@16704
    this.fovY = 2 * math_atan(math_tan(fovX * 0.5 * degToRad) / withRatio) / degToRad;
  }

  function getFovX(): Float {
    var degToRad = $Math.PI / 180;
    // math_tan@16703
    // math_atan@16704
    var halfFovX = math_atan(math_tan(this.fovY * 0.5 * degToRad) * this.screenRatio);
    var fovX = halfFovX * 2 / degToRad;
    return fovX;
  }

  function clone(): h3d.Camera {
    var c = new h3d.Camera@693(this.fovY, this.zoom, this.screenRatio, this.zNear, this.zFar, this.rightHanded);
    c = new h3d.Camera@693();
    return c;
  }

  function getInverseViewProj(): h3d.MatrixImpl {
    if (this.minv == null) {
      this.minv = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 1 == 0) {
      // initInverse@4176
      this.minv.initInverse(this.m);
      this.initFlag = this.initFlag || 1;
    }
    return this.minv;
  }

  function getInverseProj(): h3d.MatrixImpl {
    if (this.mprojInv == null) {
      this.mprojInv = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 4 == 0) {
      // initInverse@4176
      this.mprojInv.initInverse(this.mproj);
      this.initFlag = this.initFlag || 4;
    }
    return this.mprojInv;
  }

  function getInverseView(): h3d.MatrixImpl {
    if (this.mcamInv == null) {
      this.mcamInv = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 2 == 0) {
      // initInverse@4176
      this.mcamInv.initInverse(this.mcam);
      this.initFlag = this.initFlag || 2;
    }
    return this.mcamInv;
  }

  function calcDirections() {
    // math_sqrt@15808
    var _this.x = this.target.x - this.pos.x * 1 / math_sqrt(0);
    var _this.y = this.target.y - this.pos.y * 1 / math_sqrt(0);
    var _this.z = this.target.z - this.pos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var cameraRight.x = this.up.y * _this.z - this.up.z * _this.y * 1 / math_sqrt(0);
    var cameraRight.y = this.up.z * _this.x - this.up.x * _this.z * 1 / math_sqrt(0);
    var cameraRight.z = this.up.x * _this.y - this.up.y * _this.x * 1 / math_sqrt(0);
    var cameraUp.x = _this.y * cameraRight.z - _this.z * cameraRight.y;
    var cameraUp.y = _this.z * cameraRight.x - _this.x * cameraRight.z;
    var cameraUp.z = _this.x * cameraRight.y - _this.y * cameraRight.x;
    this.directions._11 = _this.x;
    this.directions._12 = _this.y;
    this.directions._13 = _this.z;
    this.directions._21 = cameraRight.x;
    this.directions._22 = cameraRight.y;
    this.directions._23 = cameraRight.z;
    this.directions._31 = cameraUp.x;
    this.directions._32 = cameraUp.y;
    this.directions._33 = cameraUp.z;
    this.directions._44 = 1;
    this.initFlag = this.initFlag || 8;
  }

  function getForward(): h3d.VectorImpl {
    var forward = new h3d.VectorImpl@664(0, 0, 0);
    if (this.directions == null) {
      this.directions = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 8 == 0) {
      // calcDirections@4116
      this.calcDirections();
    }
    forward.x = this.directions._11;
    forward.y = this.directions._12;
    forward.z = this.directions._13;
    return forward;
  }

  function getRight(): h3d.VectorImpl {
    var right = new h3d.VectorImpl@664(0, 0, 0);
    if (this.directions == null) {
      this.directions = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 8 == 0) {
      // calcDirections@4116
      this.calcDirections();
    }
    right.x = this.directions._21;
    right.y = this.directions._22;
    right.z = this.directions._23;
    return right;
  }

  function getUp(): h3d.VectorImpl {
    var up = new h3d.VectorImpl@664(0, 0, 0);
    if (this.directions == null) {
      this.directions = new h3d.MatrixImpl@649();
    }
    if (this.initFlag && 8 == 0) {
      // calcDirections@4116
      this.calcDirections();
    }
    up.x = this.directions._31;
    up.y = this.directions._32;
    up.z = this.directions._33;
    return up;
  }

  function setCubeMap(position: Int, _: h3d.VectorImpl) {
    var dx = 0;
    var dy = 0;
    var dz = 0;
    switch (face) {
      case 0:
        dx = 1;
        this.up.x = 0;
        this.up.y = 1;
        this.up.z = 0;
      case 1:
        dx = -1;
        this.up.x = 0;
        this.up.y = 1;
        this.up.z = 0;
      case 2:
        dy = 1;
        this.up.x = 0;
        this.up.y = 0;
        this.up.z = -1;
      case 3:
        dy = -1;
        this.up.x = 0;
        this.up.y = 0;
        this.up.z = 1;
      case 4:
        dz = 1;
        this.up.x = 0;
        this.up.y = 1;
        this.up.z = 0;
      case 5:
        dz = -1;
        this.up.x = 0;
        this.up.y = 1;
        this.up.z = 0;
    }
    if (position != null) {
      this.pos.x = position.x;
      this.pos.y = position.y;
      this.pos.z = position.z;
    }
    this.target.x = this.pos.x + dx;
    this.target.y = this.pos.y + dy;
    this.target.z = this.pos.z + dz;
  }

  function unproject(screenY: Float, camZ: Float, _: Float): h3d.VectorImpl {
    var p = new h3d.VectorImpl@664(screenX, screenY, camZ);
    // getInverseViewProj@4113
    p.x = p.x * this.getInverseViewProj()._11 + p.y * this.getInverseViewProj()._21 + p.z * this.getInverseViewProj()._31 + this.getInverseViewProj()._41 * 1 / p.x * this.getInverseViewProj()._14 + p.y * this.getInverseViewProj()._24 + p.z * this.getInverseViewProj()._34 + this.getInverseViewProj()._44;
    p.y = p.x * this.getInverseViewProj()._12 + p.y * this.getInverseViewProj()._22 + p.z * this.getInverseViewProj()._32 + this.getInverseViewProj()._42 * 1 / p.x * this.getInverseViewProj()._14 + p.y * this.getInverseViewProj()._24 + p.z * this.getInverseViewProj()._34 + this.getInverseViewProj()._44;
    p.z = p.x * this.getInverseViewProj()._13 + p.y * this.getInverseViewProj()._23 + p.z * this.getInverseViewProj()._33 + this.getInverseViewProj()._43 * 1 / p.x * this.getInverseViewProj()._14 + p.y * this.getInverseViewProj()._24 + p.z * this.getInverseViewProj()._34 + this.getInverseViewProj()._44;
    return p;
  }

  function rayFromScreen(pixelY: Float, sceneWidth: Float, sceneHeight: other, _: other): h3d.col.Ray {
    sceneWidth = if (sceneWidth == null) {
      -1;
    } else {
      sceneWidth;
    };
    sceneHeight = if (sceneHeight == null) {
      -1;
    } else {
      sceneHeight;
    };
    var engine = h3d.$Engine.CURRENT;
    if (0 > sceneWidth) {
      sceneWidth = engine.width;
    }
    if (0 > sceneHeight) {
      sceneHeight = engine.height;
    }
    var rx = pixelX / sceneWidth - 0.5 * 2;
    var ry = 0.5 - pixelY / sceneHeight * 2;
    // unproject@4121
    // unproject@4121
    new h3d.col.Ray@1406().px = this.unproject(rx, ry, 0).x;
    new h3d.col.Ray@1406().py = this.unproject(rx, ry, 0).y;
    new h3d.col.Ray@1406().pz = this.unproject(rx, ry, 0).z;
    new h3d.col.Ray@1406().lx = this.unproject(rx, ry, 1).x - this.unproject(rx, ry, 0).x;
    new h3d.col.Ray@1406().ly = this.unproject(rx, ry, 1).y - this.unproject(rx, ry, 0).y;
    new h3d.col.Ray@1406().lz = this.unproject(rx, ry, 1).z - this.unproject(rx, ry, 0).z;
    // normalize@7425
    new h3d.col.Ray@1406().normalize();
    return new h3d.col.Ray@1406();
  }

  function update() {
    if (this.follow != null) {
      // localToGlobal@3900
      var fpos = this.follow.pos.localToGlobal(null);
      // localToGlobal@3900
      var ftarget = this.follow.target.localToGlobal(null);
      this.pos.x = fpos.x;
      this.pos.y = fpos.y;
      this.pos.z = fpos.z;
      this.target.x = ftarget.x;
      this.target.y = ftarget.y;
      this.target.z = ftarget.z;
      if (this.follow.pos.name != null) {
        var p = this.follow.pos;
        while (p != null) {
          if (p.currentAnimation != null) {
            var v = p.currentAnimation.onEvent(this.follow.pos.name, "FOVY");
            if (v != null) {
              this.fovY = v;
              break;
            }
          }
          p = p.parent;
        }
      }
    }
    // makeCameraMatrix@4131
    this.makeCameraMatrix(this.mcam);
    // makeFrustumMatrix@4133
    this.makeFrustumMatrix(this.mproj);
    // multiply@4170
    this.m.multiply(this.mcam, this.mproj);
    this.initFlag = 0;
    // loadMatrix@4204
    this.frustum.loadMatrix(this.m);
  }

  function getFrustumCorners(zMin: other, _: other): hl.types.ArrayObj {
    zMax = if (zMax == null) {
      1;
    } else {
      zMax;
    };
    zMin = if (zMin == null) {
      0;
    } else {
      zMin;
    };
    // alloc_array@333
    // unproject@4121
    alloc_array([missing expr], 8)[0] = this.unproject(-1, 1, zMin);
    // unproject@4121
    alloc_array([missing expr], 8)[1] = this.unproject(1, 1, zMin);
    // unproject@4121
    alloc_array([missing expr], 8)[2] = this.unproject(1, -1, zMin);
    // unproject@4121
    alloc_array([missing expr], 8)[3] = this.unproject(-1, -1, zMin);
    // unproject@4121
    alloc_array([missing expr], 8)[4] = this.unproject(-1, 1, zMax);
    // unproject@4121
    alloc_array([missing expr], 8)[5] = this.unproject(1, 1, zMax);
    // unproject@4121
    alloc_array([missing expr], 8)[6] = this.unproject(1, -1, zMax);
    // unproject@4121
    alloc_array([missing expr], 8)[7] = this.unproject(-1, -1, zMax);
    // <none>@334
    return <none>(alloc_array([missing expr], 8));
  }

  function lostUp(): Bool {
    var _this.x = this.pos.x;
    var _this.y = this.pos.y;
    var _this.z = this.pos.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_abs@16696
    return false;
  }

  function getViewDirection(dy: Float, dz: Float, _: other): h3d.VectorImpl {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    var a = new h3d.VectorImpl@664(dx, dy, dz);
    a.x = a.x * this.mcam._11 + a.y * this.mcam._21 + a.z * this.mcam._31;
    a.y = a.x * this.mcam._12 + a.y * this.mcam._22 + a.z * this.mcam._32;
    a.z = a.x * this.mcam._13 + a.y * this.mcam._23 + a.z * this.mcam._33;
    // math_sqrt@15808
    a.x = a.x * 1 / math_sqrt(0);
    a.y = a.y * 1 / math_sqrt(0);
    a.z = a.z * 1 / math_sqrt(0);
    return a;
  }

  function movePosAxis(dy: Float, dz: Float, _: other) {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    var _this.z = dx * this.mcam._13 + dy * this.mcam._23 + dz * this.mcam._33;
    var _this.x = dx * this.mcam._11 + dy * this.mcam._21 + dz * this.mcam._31;
    var _this.y = dx * this.mcam._12 + dy * this.mcam._22 + dz * this.mcam._32;
    this.pos.x = this.pos.x + _this.x;
    this.pos.y = this.pos.y + _this.y;
    this.pos.z = this.pos.z + _this.z;
  }

  function moveTargetAxis(dy: Float, dz: Float, _: other) {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    var _this.z = dx * this.mcam._13 + dy * this.mcam._23 + dz * this.mcam._33;
    var _this.x = dx * this.mcam._11 + dy * this.mcam._21 + dz * this.mcam._31;
    var _this.y = dx * this.mcam._12 + dy * this.mcam._22 + dz * this.mcam._32;
    this.target.x = this.target.x + _this.x;
    this.target.y = this.target.y + _this.y;
    this.target.z = this.target.z + _this.z;
  }

  function forward(_: other) {
    speed = if (speed == null) {
      1;
    } else {
      speed;
    };
    var c = 1 - 0.025 * speed;
    this.pos.x = this.target.x + this.pos.x - this.target.x * c;
    this.pos.y = this.target.y + this.pos.y - this.target.y * c;
    this.pos.z = this.target.z + this.pos.z - this.target.z * c;
  }

  function backward(_: other) {
    speed = if (speed == null) {
      1;
    } else {
      speed;
    };
    var c = 1 + 0.025 * speed;
    this.pos.x = this.target.x + this.pos.x - this.target.x * c;
    this.pos.y = this.target.y + this.pos.y - this.target.y * c;
    this.pos.z = this.target.z + this.pos.z - this.target.z * c;
  }

  function makeCameraMatrix(_: h3d.MatrixImpl) {
    var _this.x = this.target.x - this.pos.x;
    var _this.y = this.target.y - this.pos.y;
    var _this.z = this.target.z - this.pos.z;
    if (this.rightHanded) {
      _this.x = _this.x * -1;
      _this.y = _this.y * -1;
      _this.z = _this.z * -1;
    }
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    _this.x = this.up.y * _this.z - this.up.z * _this.y;
    _this.y = this.up.z * _this.x - this.up.x * _this.z;
    _this.z = this.up.x * _this.y - this.up.y * _this.x;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    if (math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) == 0) {
      _this.x = _this.y;
      _this.y = _this.z;
      _this.z = _this.x;
    }
    _this.x = _this.x * _this.z - _this.y * _this.y;
    _this.y = _this.y * _this.x - _this.z * _this.z;
    _this.z = _this.z * _this.y - _this.x * _this.x;
    m._11 = _this.x;
    m._12 = _this.x;
    m._13 = _this.z;
    m._14 = 0;
    m._21 = _this.y;
    m._22 = _this.y;
    m._23 = _this.x;
    m._24 = 0;
    m._31 = _this.z;
    m._32 = _this.z;
    m._33 = _this.y;
    m._34 = 0;
    m._41 = -_this.x * this.pos.x + _this.y * this.pos.y + _this.z * this.pos.z;
    m._42 = -_this.x * this.pos.x + _this.y * this.pos.y + _this.z * this.pos.z;
    m._43 = -_this.z * this.pos.x + _this.x * this.pos.y + _this.y * this.pos.z;
    m._44 = 1;
  }

  function setTransform(_: h3d.MatrixImpl) {
    this.pos.x = m._41;
    this.pos.y = m._42;
    this.pos.z = m._43;
    // getDirection@4186
    this.target.x = this.pos.x + m.getDirection().x;
    this.target.y = this.pos.y + m.getDirection().y;
    this.target.z = this.pos.z + m.getDirection().z;
  }

  function makeFrustumMatrix(_: h3d.MatrixImpl) {
    // zero@4146
    m.zero();
    var bounds = this.orthoBounds;
    if (bounds != null) {
      var w = 1 / bounds.xMax - bounds.xMin;
      var h = 1 / bounds.yMax - bounds.yMin;
      var d = 1 / bounds.zMax - bounds.zMin;
      m._11 = 2 * w;
      m._22 = 2 * h;
      m._33 = d;
      m._41 = -bounds.xMin + bounds.xMax * w;
      m._42 = -bounds.yMin + bounds.yMax * h;
      m._43 = -bounds.zMin * d;
      m._44 = 1;
    } else {
      var degToRad = $Math.PI / 180;
      // math_tan@16703
      // math_atan@16704
      var halfFovX = math_atan(math_tan(this.fovY * 0.5 * degToRad) * this.screenRatio);
      // math_tan@16703
      var scale = this.zoom / math_tan(halfFovX);
      m._11 = scale;
      m._22 = scale * this.screenRatio;
      if (this.reverseDepth) {
      }
      m._33 = this.zFar / this.zFar - this.zNear;
      m._34 = 1;
      if (this.reverseDepth) {
      }
      m._43 = -this.zNear * this.zFar / this.zFar - this.zNear;
      m._31 = this.jitterOffsetX;
      m._32 = this.jitterOffsetY;
    }
    m._11 = m._11 + this.viewX * m._14;
    m._21 = m._21 + this.viewX * m._24;
    m._31 = m._31 + this.viewX * m._34;
    m._41 = m._41 + this.viewX * m._44;
    m._12 = m._12 + this.viewY * m._14;
    m._22 = m._22 + this.viewY * m._24;
    m._32 = m._32 + this.viewY * m._34;
    m._42 = m._42 + this.viewY * m._44;
    if (this.rightHanded) {
      m._33 = m._33 * -1;
      m._34 = m._34 * -1;
    }
  }

  function projectInline(y: Float, z: Float, screenWidth: Float, screenHeight: Float, snapToPixel: Float, _: other): h3d.VectorImpl {
    snapToPixel = if (snapToPixel == null) {
      true;
    } else {
      snapToPixel;
    };
    var p = new h3d.VectorImpl@664(0, 0, 0);
    p.x = x;
    p.y = y;
    p.z = z;
    p.x = p.x * this.m._11 + p.y * this.m._21 + p.z * this.m._31 + this.m._41 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.y = p.x * this.m._12 + p.y * this.m._22 + p.z * this.m._32 + this.m._42 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.z = p.x * this.m._13 + p.y * this.m._23 + p.z * this.m._33 + this.m._43 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.x = p.x + 1 * 0.5 * screenWidth;
    p.y = -p.y + 1 * 0.5 * screenHeight;
    if (snapToPixel) {
      // math_round@16697
      p.x = math_round(p.x);
      // math_round@16697
      p.y = math_round(p.y);
    }
    return p;
  }

  function project(y: Float, z: Float, screenWidth: Float, screenHeight: Float, snapToPixel: Float, p: other, _: h3d.VectorImpl): h3d.VectorImpl {
    snapToPixel = if (snapToPixel == null) {
      true;
    } else {
      snapToPixel;
    };
    if (p == null) {
      p = new h3d.VectorImpl@664(0, 0, 0);
    }
    p.x = x;
    p.y = y;
    p.z = z;
    p.x = p.x * this.m._11 + p.y * this.m._21 + p.z * this.m._31 + this.m._41 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.y = p.x * this.m._12 + p.y * this.m._22 + p.z * this.m._32 + this.m._42 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.z = p.x * this.m._13 + p.y * this.m._23 + p.z * this.m._33 + this.m._43 * 1 / p.x * this.m._14 + p.y * this.m._24 + p.z * this.m._34 + this.m._44;
    p.x = p.x + 1 * 0.5 * screenWidth;
    p.y = -p.y + 1 * 0.5 * screenHeight;
    if (snapToPixel) {
      // math_round@16697
      p.x = math_round(p.x);
      // math_round@16697
      p.y = math_round(p.y);
    }
    return p;
  }

  function distanceToDepth(_: Float): Float {
    var invDist = 1 / dist;
    var fDivN = this.zFar / this.zNear;
    var a = if (this.reverseDepth) {
      fDivN - 1;
    } else {
      1 - fDivN;
    };
    var b = if (this.reverseDepth) {
      1 / this.zFar;
    } else {
      1 / this.zNear;
    };
    return this.zFar / a * invDist - b;
  }

  function depthToDistance(_: Float): Float {
    var d = 0;
    d = 1;
    d = depth;
    var fDivN = this.zFar / this.zNear;
    var a = if (this.reverseDepth) {
      fDivN - 1;
    } else {
      1 - fDivN;
    };
    var b = if (this.reverseDepth) {
      1 / this.zFar;
    } else {
      1 / this.zNear;
    };
    return 1 / a / this.zFar * d + b;
  }

  function load(_: h3d.Camera) {
    this.pos.x = cam.pos.x;
    this.pos.y = cam.pos.y;
    this.pos.z = cam.pos.z;
    this.target.x = cam.target.x;
    this.target.y = cam.target.y;
    this.target.z = cam.target.z;
    this.up.x = cam.up.x;
    this.up.y = cam.up.y;
    this.up.z = cam.up.z;
    if (cam.orthoBounds != null) {
      this.orthoBounds = new h3d.col.Bounds@672();
      // load@4260
      this.orthoBounds.load(cam.orthoBounds);
    } else {
      this.orthoBounds = null;
    }
    this.fovY = cam.fovY;
    this.screenRatio = cam.screenRatio;
    this.zoom = cam.zoom;
    this.zNear = cam.zNear;
    this.zFar = cam.zFar;
    if (cam.follow != null) {
      this.follow = {pos: cam.follow.pos, target: cam.follow.target};
    } else {
      this.follow = null;
    }
    this.viewX = cam.viewX;
    this.viewY = cam.viewY;
    this.rightHanded = cam.rightHanded;
    this.reverseDepth = cam.reverseDepth;
    // update@4123
    this.update();
  }
}

