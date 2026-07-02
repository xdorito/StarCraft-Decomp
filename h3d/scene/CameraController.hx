// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$CameraController extends hl.Class {

  dynamic function getCameraControllerClassIdx(): Int {
    // getClass@15771
    // indexOf@75
    return getCameraControllersClass().indexOf(getClass(ctrl), null);
  }

  dynamic function __constructor__(parent: other, _: h3d.scene.Object) {
    if (this.onCustomEvent == null) {
      // closure : onCustomEvent@29846
      this.onCustomEvent = this.onCustomEvent;
    }
    if (this.onClick == null) {
      // closure : onClick@29847
      this.onClick = this.onClick;
    }
    this.targetOffset = new h3d.Vector4Impl@323(0, 0, 0, 0);
    this.targetPos = new h3d.VectorImpl@664(0.4, $Math.PI / 4, $Math.PI * 5 / 13);
    this.curOffset = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.curPos = new h3d.VectorImpl@664(0, 0, 0);
    this.moveY = 0;
    this.moveX = 0;
    this.absStartMouseY = 0;
    this.absStartMouseX = 0;
    this.pushStartY = 0;
    this.pushStartX = 0;
    this.pushY = 0;
    this.pushX = 0;
    this.pushing = -1;
    this.moveSpeed = 1;
    this.wantedFOV = 60;
    this.lockZPlanes = false;
    this.smooth = 0.6;
    this.panSpeed = 1;
    this.rotateSpeed = 1;
    this.friction = 0.4;
    this.zoomAmount = 1.15;
    this.enableZoom = true;
    this.maxDistance = 100000000000000000000;
    this.minDistance = 0.1;
  }

  dynamic function getCameraControllersClass(): hl.types.ArrayObj {
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = h3d.scene.$OrbitCameraController;
    alloc_array([missing expr], 2)[1] = h3d.scene.$FPSCameraController;
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }
}

class h3d.scene.CameraController extends h3d.scene.Object {
  var minDistance: Float;
  var maxDistance: Float;
  var enableZoom: Bool;
  var zoomAmount: Float;
  var friction: Float;
  var rotateSpeed: Float;
  var panSpeed: Float;
  var smooth: Float;
  var lockZPlanes: Bool;
  var wantedFOV: Float;
  var moveSpeed: Float;
  var scene: h3d.scene.Scene;
  var pushing: Int;
  var pushX: Float;
  var pushY: Float;
  var pushStartX: Float;
  var pushStartY: Float;
  var absStartMouseX: Int;
  var absStartMouseY: Int;
  var moveX: Float;
  var moveY: Float;
  var curPos: h3d.VectorImpl;
  var curOffset: h3d.Vector4Impl;
  var targetPos: h3d.VectorImpl;
  var targetOffset: h3d.Vector4Impl;
  var pushTime: Float;
  var startPush: h2d.col.PointImpl;

  dynamic function onClick(_: hxd.Event) {}

  dynamic function onCustomEvent(_: hxd.Event) {}

  static function getCameraControllerClassIdx(ctrl: h3d.scene.CameraController): Int {
    // getClass@15771
    // indexOf@75
    return getCameraControllersClass().indexOf(getClass(ctrl), null);
  }

  static function __constructor__(distance: h3d.scene.CameraController, parent: other, _: h3d.scene.Object) {
    if (this.onCustomEvent == null) {
      // closure : onCustomEvent@29846
      this.onCustomEvent = this.onCustomEvent;
    }
    if (this.onClick == null) {
      // closure : onClick@29847
      this.onClick = this.onClick;
    }
    this.targetOffset = new h3d.Vector4Impl@323(0, 0, 0, 0);
    this.targetPos = new h3d.VectorImpl@664(0.4, $Math.PI / 4, $Math.PI * 5 / 13);
    this.curOffset = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.curPos = new h3d.VectorImpl@664(0, 0, 0);
    this.moveY = 0;
    this.moveX = 0;
    this.absStartMouseY = 0;
    this.absStartMouseX = 0;
    this.pushStartY = 0;
    this.pushStartX = 0;
    this.pushY = 0;
    this.pushX = 0;
    this.pushing = -1;
    this.moveSpeed = 1;
    this.wantedFOV = 60;
    this.lockZPlanes = false;
    this.smooth = 0.6;
    this.panSpeed = 1;
    this.rotateSpeed = 1;
    this.friction = 0.4;
    this.zoomAmount = 1.15;
    this.enableZoom = true;
    this.maxDistance = 100000000000000000000;
    this.minDistance = 0.1;
  }

  static function getCameraControllersClass(): hl.types.ArrayObj {
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = h3d.scene.$OrbitCameraController;
    alloc_array([missing expr], 2)[1] = h3d.scene.$FPSCameraController;
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }

  function get_distance(): Float {
    return this.curPos.x / this.curOffset.w;
  }

  function get_targetDistance(): Float {
    return this.targetPos.x / this.targetOffset.w;
  }

  function get_theta(): Float {
    return this.curPos.y;
  }

  function get_phi(): Float {
    return this.curPos.z;
  }

  function get_fovY(): Float {
    return this.curOffset.w;
  }

  function get_target(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.curOffset.x, this.curOffset.y, this.curOffset.z);
  }

  function onAdd() {
    // onAdd@3913
    this.onAdd();
    // getScene@3918
    this.scene = this.getScene();
    // closure : onEvent@29844
    // addEventListener@3964
    this.scene.addEventListener(this.onEvent);
    if (this.curOffset.w == 0) {
      this.curPos.x = this.curPos.x * this.scene.camera.fovY;
    }
    this.curOffset.w = this.scene.camera.fovY;
    this.targetPos.x = this.curPos.x;
    this.targetPos.y = this.curPos.y;
    this.targetPos.z = this.curPos.z;
    this.targetOffset.x = this.curOffset.x;
    this.targetOffset.y = this.curOffset.y;
    this.targetOffset.z = this.curOffset.z;
    this.targetOffset.w = this.curOffset.w;
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    // closure : onEvent@29844
    // removeEventListener@3965
    this.scene = null;
  }

  function sync(_: h3d.scene.RenderContext) {
    if (ctx.scene.renderer.renderMode == [unknown enum variant]) {
      return;
    }
    if (!ctx.visibleFlag) {
      if (this.flags && 64 == 0) {
        // sync@3931
        this.sync(ctx);
        return;
      }
    }
    if (this.moveX != 0) {
      this.targetPos.y = this.targetPos.y + this.moveX * 0.003 * this.rotateSpeed;
      this.moveX = this.moveX * 1 - this.friction;
      // math_abs@16696
      this.moveX = 0;
    }
    if (this.moveY != 0) {
      this.targetPos.z = this.targetPos.z - this.moveY * 0.003 * this.rotateSpeed;
      var E = 0.00002;
      var bound = $Math.PI - E;
      this.targetPos.z = E;
      this.targetPos.z = bound;
      this.moveY = this.moveY * 1 - this.friction;
      // math_abs@16696
      this.moveY = 0;
    }
    // math_pow@620
    var dt = 1 - math_pow(this.smooth, ctx.elapsedTime * 60);
    dt = 1;
    this.curOffset.x = this.curOffset.x + dt * this.targetOffset.x - this.curOffset.x;
    this.curOffset.y = this.curOffset.y + dt * this.targetOffset.y - this.curOffset.y;
    this.curOffset.z = this.curOffset.z + dt * this.targetOffset.z - this.curOffset.z;
    this.curOffset.w = this.curOffset.w + dt * this.targetOffset.w - this.curOffset.w;
    this.curPos.x = this.curPos.x + dt * this.targetPos.x - this.curPos.x;
    this.curPos.y = this.curPos.y + dt * this.targetPos.y - this.curPos.y;
    this.curPos.z = this.curPos.z + dt * this.targetPos.z - this.curPos.z;
    // syncCamera@29843
    this.syncCamera();
    // sync@3931
    this.sync(ctx);
  }

  function set(theta: other, phi: other, target: other, fovY: h3d.VectorImpl, _: other) {
    if (theta != null) {
      this.targetPos.y = theta;
    }
    if (phi != null) {
      this.targetPos.z = phi;
    }
    if (target != null) {
      this.targetOffset.x = target.x;
      this.targetOffset.y = target.y;
      this.targetOffset.z = target.z;
      this.targetOffset.w = this.targetOffset.w;
    }
    if (fovY != null) {
      this.targetOffset.w = fovY;
    }
    if (distance != null) {
      if (this.targetOffset.w == 0) {
      }
      this.targetPos.x = distance * this.targetOffset.w;
    }
  }

  function loadFromCamera(_: other) {
    animate = if (animate == null) {
      false;
    } else {
      animate;
    };
    var scene = if (this.scene == null) {
      // getScene@3918
      this.getScene();
    } else {
      this.scene;
    };
    if (scene == null) {
      // thrown@23
      throw thrown("Not in scene")
    }
    this.targetOffset.x = scene.camera.target.x;
    this.targetOffset.y = scene.camera.target.y;
    this.targetOffset.z = scene.camera.target.z;
    this.targetOffset.w = 1;
    this.targetOffset.w = scene.camera.fovY;
    var _this.x = scene.camera.pos.x - scene.camera.target.x;
    var _this.y = scene.camera.pos.y - scene.camera.target.y;
    var _this.z = scene.camera.pos.z - scene.camera.target.z;
    // math_sqrt@15808
    var r = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    // math_atan2@16707
    // math_acos@16705
    this.targetPos.x = r;
    this.targetPos.y = math_atan2(_this.y, _this.x);
    this.targetPos.z = math_acos(_this.z / r);
    this.targetPos.x = this.targetPos.x * this.targetOffset.w;
    this.curOffset.w = scene.camera.fovY;
    if (!animate) {
      // toTarget@29837
      this.toTarget();
    } else {
      // syncCamera@29843
      this.syncCamera();
    }
  }

  function initFromScene() {
    // getScene@3918
    var scene = this.getScene();
    if (scene == null) {
      // thrown@23
      throw thrown("Not in scene")
    }
    // getBounds@3903
    var bounds = scene.getBounds(null, null);
    var center.x = bounds.xMin + bounds.xMax * 0.5;
    var center.y = bounds.yMin + bounds.yMax * 0.5;
    var center.z = bounds.zMin + bounds.zMax * 0.5;
    scene.camera.target.x = center.x;
    scene.camera.target.y = center.y;
    scene.camera.target.z = center.z;
    var d = new h3d.VectorImpl@664(bounds.xMax - center.x, bounds.yMax - center.y, bounds.zMax - center.z);
    d.x = d.x * 5;
    d.y = d.y * 5;
    d.z = d.z * 5;
    d.z = d.z * 0.5;
    d = new h3d.VectorImpl@664(d.x + center.x, d.y + center.y, d.z + center.z);
    scene.camera.pos.x = d.x;
    scene.camera.pos.y = d.y;
    scene.camera.pos.z = d.z;
    // loadFromCamera@29835
    this.loadFromCamera(null);
  }

  function toTarget() {
    this.curPos.x = this.targetPos.x;
    this.curPos.y = this.targetPos.y;
    this.curPos.z = this.targetPos.z;
    this.curOffset.x = this.targetOffset.x;
    this.curOffset.y = this.targetOffset.y;
    this.curOffset.z = this.targetOffset.z;
    this.curOffset.w = this.targetOffset.w;
    // syncCamera@29843
    this.syncCamera();
  }

  function fov(_: Dynamic) {
    this.targetOffset.w = this.targetOffset.w + delta;
    this.targetOffset.w = 179;
    this.targetOffset.w = 1;
  }

  function offset(_: h3d.VectorImpl) {
    this.targetOffset.x = this.targetOffset.x - pt.x;
    this.targetOffset.y = this.targetOffset.y - pt.y;
    this.targetOffset.z = this.targetOffset.z - pt.z;
  }

  function pan(dy: Float, dz: Float, _: other) {
    dz = if (dz == null) {
      0;
    } else {
      dz;
    };
    var _this.w = 1;
    // update@4123
    this.scene.camera.update();
    // getInverseView@4115
    var _this.x = dx * this.scene.camera.getInverseView()._11 + dy * this.scene.camera.getInverseView()._21 + dz * this.scene.camera.getInverseView()._31;
    var _this.y = dx * this.scene.camera.getInverseView()._12 + dy * this.scene.camera.getInverseView()._22 + dz * this.scene.camera.getInverseView()._32;
    var _this.z = dx * this.scene.camera.getInverseView()._13 + dy * this.scene.camera.getInverseView()._23 + dz * this.scene.camera.getInverseView()._33;
    _this.w = 0;
    this.targetOffset = new h3d.Vector4Impl@323(this.targetOffset.x + _this.x, this.targetOffset.y + _this.y, this.targetOffset.z + _this.z, this.targetOffset.w + _this.w);
  }

  function rot(dy: Float, _: Float) {
    this.moveX = this.moveX + dx;
    this.moveY = this.moveY + dy;
  }

  function zoom(_: Float) {
    if (this.enableZoom) {
      var dist = this.targetPos.x / this.targetOffset.w;
      if (0 <= delta) {
      }
      // math_pow@620
      this.targetPos.x = this.targetPos.x * math_pow(this.zoomAmount, delta);
      var expectedDist = this.targetPos.x / this.targetOffset.w;
      this.targetPos.x = this.minDistance * this.targetOffset.w;
      this.targetPos.x = this.maxDistance * this.targetOffset.w;
    } else {
      // pan@29840
      this.pan(0, 0, -this.panSpeed * delta);
    }
  }

  function syncCamera() {
    // getScene@3918
    var cam = this.getScene().camera;
    var distance = this.curPos.x / this.curOffset.w;
    cam.target.x = this.curOffset.x;
    cam.target.y = this.curOffset.y;
    cam.target.z = this.curOffset.z;
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    // math_sin@16701
    // math_cos@16700
    cam.pos.x = distance * math_cos(this.curPos.y) * math_sin(this.curPos.z) + cam.target.x;
    cam.pos.y = distance * math_sin(this.curPos.y) * math_sin(this.curPos.z) + cam.target.y;
    cam.pos.z = distance * math_cos(this.curPos.z) + cam.target.z;
    if (!this.lockZPlanes) {
      // max@394
      cam.zNear = max(distance * 0.01, 0.1);
      // max@394
      cam.zFar = max(distance * 100, 1000);
    }
    cam.fovY = this.curOffset.w;
    // update@4123
    cam.update();
  }

  function onEvent(_: hxd.Event) {
    var p = this;
    while (p != null) {
      if (p.flags && 2 == 0) {
        e.propagate = true;
        return;
      }
      p = p.parent;
    }
    this.onCustomEvent(e);
    if (e.propagate == false) {
      return;
    }
    this.onEventInternal(e);
  }

  function onEventInternal(_: hxd.Event) {}
}

class h3d.scene.$OrbitCameraController extends hl.Class {

  dynamic function __constructor__(parent: other, _: h3d.scene.Object) {
    this.moveCount = 0;
    // __constructor__@29850
    __constructor__(this, distance, parent);
    this.name = "OrbitCameraController";
  }
}

class h3d.scene.$FPSCameraController extends hl.Class {

  dynamic function __constructor__(parent: other, _: h3d.scene.Object) {
    this.snapToGround = true;
    this.zFar = 10000;
    this.zNear = 0.1;
    this.camSpeed = 1;
    // __constructor__@29850
    __constructor__(this, distance, parent);
    this.name = "FPSCameraController";
  }
}

// <failed to decompile class h3d.scene.OrbitCameraController>

class h3d.scene.FPSCameraController extends h3d.scene.CameraController {
  var camSpeed: Float;
  var zNear: Float;
  var zFar: Float;
  var snapToGround: Bool;

  static function __constructor__(distance: h3d.scene.FPSCameraController, parent: other, _: h3d.scene.Object) {
    this.snapToGround = true;
    this.zFar = 10000;
    this.zNear = 0.1;
    this.camSpeed = 1;
    // __constructor__@29850
    __constructor__(this, distance, parent);
    this.name = "FPSCameraController";
  }

  function sync(_: h3d.scene.RenderContext) {
    // getScene@3918
    var cam = this.getScene().camera;
    cam.orthoBounds = null;
    this.curOffset.w = this.wantedFOV;
    this.targetOffset.w = this.wantedFOV;
    var old = ctx.elapsedTime;
    ctx.elapsedTime = hxd.$Timer.dt;
    this.lockZPlanes = true;
    // sync@29833
    this.sync(ctx);
    cam.fovY = this.wantedFOV;
    cam.zNear = this.zNear;
    cam.zFar = this.zFar;
    ctx.elapsedTime = old;
    if (this.pushing != 2) {
    }
    if (this.pushing == 1) {
      // moveKeys@30478
      this.moveKeys();
    }
  }

  function onEventInternal(_: hxd.Event) {
    switch (e.kind.constructorIndex) {
      case 0:
        this.pushing = e.button;
        if (this.pushing == 0) {
          // isDown@15802
          if (isDown(18)) {
            this.pushing = 2;
          }
        }
        this.pushTime = sys_time();
        this.pushX = e.relX;
        this.pushStartX = e.relX;
        this.pushY = e.relY;
        this.pushStartY = e.relY;
        this.startPush = new h2d.col.PointImpl@447(this.pushX, this.pushY);
        // set_mouseMode@2979
      case 2:
        switch (this.pushing) {
          case 1:
            var m = 0.1 * this.panSpeed / 25;
            // lookAround@30479
            this.lookAround(-e.relX - this.pushX * m, e.relY - this.pushY * m);
            this.pushX = e.relX;
            this.pushY = e.relY;
          case 2:
            this.pushX = e.relX;
            this.pushY = e.relY;
        }
      case 5:
        if (this.pushing != 2) {
        }
        if (this.pushing == 1) {
          this.camSpeed = this.camSpeed / 1.1;
        } else {
          this.camSpeed = this.camSpeed * 1.1;
        }
      case 6:
        // set_mouseMode@2979
      case 1:
        if (this.pushing != e.button) {
        }
        if (this.pushing == 2) {
          this.pushing = -1;
          this.startPush = null;
          if (e.kind == [unknown enum variant]) {
            // math_sqrt@15808
          }
        }
        if (false) {
          this.onClick(e);
        }
        // set_mouseMode@2979
    }
  }

  function moveKeys() {
    // getScene@3918
    var cam = this.getScene().camera;
    var mov = new h3d.VectorImpl@664(0, 0, 0);
    // isDown@15802
    if (!isDown(38)) {
      // isDown@15802
      if (!isDown(90)) {
        // isDown@15802
      }
    }
    if (isDown(87)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._11 * -1, mov.y + cam.directions._12 * -1, mov.z + cam.directions._13 * -1);
    }
    // isDown@15802
    if (!isDown(40)) {
      // isDown@15802
    }
    if (isDown(83)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._11, mov.y + cam.directions._12, mov.z + cam.directions._13);
    }
    // isDown@15802
    if (!isDown(37)) {
      // isDown@15802
    }
    if (isDown(81)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._21, mov.y + cam.directions._22, mov.z + cam.directions._23);
    }
    // isDown@15802
    if (!isDown(39)) {
      // isDown@15802
    }
    if (isDown(68)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._21 * -1, mov.y + cam.directions._22 * -1, mov.z + cam.directions._23 * -1);
    }
    // isDown@15802
    if (isDown(65)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._31 * -1, mov.y + cam.directions._32 * -1, mov.z + cam.directions._33 * -1);
    }
    // isDown@15802
    if (isDown(69)) {
      if (cam.directions == null) {
        cam.directions = new h3d.MatrixImpl@649();
      }
      if (cam.initFlag && 8 == 0) {
        // calcDirections@4116
        cam.calcDirections();
      }
      mov = new h3d.VectorImpl@664(mov.x + cam.directions._31, mov.y + cam.directions._32, mov.z + cam.directions._33);
    }
    if (mov.x == 0) {
      if (mov.y == 0) {
        if (mov.z == 0) {
          return;
        }
      }
    }
    var delta = new h3d.VectorImpl@664(mov.x * this.moveSpeed, mov.y * this.moveSpeed, mov.z * this.moveSpeed);
    // offset@29839
    this.offset(delta);
  }

  function lookAround(dphi: Float, _: Float) {
    // math_cos@16700
    // math_sin@16701
    var tx = this.targetOffset.x + this.curPos.x / this.curOffset.w * math_cos(this.curPos.y) * math_sin(this.curPos.z);
    // math_sin@16701
    // math_sin@16701
    var ty = this.targetOffset.y + this.curPos.x / this.curOffset.w * math_sin(this.curPos.y) * math_sin(this.curPos.z);
    // math_cos@16700
    var tz = this.targetOffset.z + this.curPos.x / this.curOffset.w * math_cos(this.curPos.z);
    this.targetPos.y = this.curPos.y - dtheta;
    var min = 0.031415926535897934;
    this.targetPos.z = this.curPos.z - dphi;
    this.curOffset.x = this.curOffset.w;
    // math_cos@16700
    // math_sin@16701
    this.targetOffset.x = tx - this.curPos.x / this.curOffset.w * math_cos(this.targetPos.y) * math_sin(this.targetPos.z);
    // math_sin@16701
    // math_sin@16701
    this.targetOffset.y = ty - this.curPos.x / this.curOffset.w * math_sin(this.targetPos.y) * math_sin(this.targetPos.z);
    // math_cos@16700
    this.targetOffset.z = tz - this.curPos.x / this.curOffset.w * math_cos(this.targetPos.z);
    this.curOffset.x = this.targetOffset.x;
    this.curOffset.y = this.targetOffset.y;
    this.curOffset.z = this.targetOffset.z;
    this.curOffset.w = this.targetOffset.w;
    this.curPos.x = this.targetPos.x;
    this.curPos.y = this.targetPos.y;
    this.curPos.z = this.targetPos.z;
  }
}

