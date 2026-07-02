// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.CameraManager {
  var zoomBounds: other;
  var res: hrt.prefab.l3d.Camera;
  var camera: h3d.Camera;
  var drag: other;
  var target: other;
  var current: other;
  var moveDir: h2d.col.PointImpl;
  var moveTarget: h3d.VectorImpl;
  var editor: ui.input.editor.EditorController;
  var m: h2d.col.Matrix;

  static function __constructor__(res: ui.input.editor.CameraManager, editor: hrt.prefab.l3d.Camera, _: ui.input.editor.EditorController) {
    this.m = new h2d.col.Matrix@1353();
    this.res = res;
    this.editor = editor;
    // get_game@15263
    this.camera = this.get_game().s3d.camera;
    this.zoomBounds = {max: $Const.EditorMaxZoom, min: $Const.EditorMinZoom};
    // reset@15272
    this.reset();
  }

  function get_game(): Game {
    return $Game._inst;
  }

  function update(_: Float) {
    if (this.moveTarget != null) {
      this.camera.target.x = this.camera.target.x + this.moveTarget.x - this.camera.target.x * 15 * dt;
      this.camera.target.y = this.camera.target.y + this.moveTarget.y - this.camera.target.y * 15 * dt;
      this.camera.target.z = this.camera.target.z + this.moveTarget.z - this.camera.target.z * 15 * dt;
      this.moveTarget = null;
    }
    var fps = dt * hxd.$Timer.wantedFPS;
    // math_pow@620
    this.moveDir.x = this.moveDir.x * math_pow(0.75, fps);
    this.moveDir.y = this.moveDir.y * math_pow(0.75, fps);
    var k = 0.3 + 0.7 * this.current.zoom * fps;
    // getTranslateAxis@15276
    switch (this.getTranslateAxis()) {
      case 0:
        // math_cos@16700
        // math_sin@16701
        this.m.a = math_cos(this.current.ax - 1.5707963267948966);
        this.m.b = math_sin(this.current.ax - 1.5707963267948966);
        this.m.c = -math_sin(this.current.ax - 1.5707963267948966);
        this.m.d = math_cos(this.current.ax - 1.5707963267948966);
        this.m.x = 0;
        this.m.y = 0;
        if (this.moveDir.y != 0) {
          this.camera.target.z = this.camera.target.z - this.moveDir.y * k * 0.7;
        }
        if (this.moveDir.x != 0) {
          var move.x = this.moveDir.x;
          var move.y = 0;
          var t.x = move.x * this.m.a + move.y * this.m.c + this.m.x;
          var t.y = move.x * this.m.b + move.y * this.m.d + this.m.y;
          this.camera.target.x = this.camera.target.x + t.x * k;
          this.camera.target.y = this.camera.target.y + t.y * k;
        }
      case 2:
        // math_cos@16700
        // math_sin@16701
        this.m.a = math_cos(this.current.ax - 1.5707963267948966);
        this.m.b = math_sin(this.current.ax - 1.5707963267948966);
        this.m.c = -math_sin(this.current.ax - 1.5707963267948966);
        this.m.d = math_cos(this.current.ax - 1.5707963267948966);
        this.m.x = 0;
        this.m.y = 0;
        t.x = this.moveDir.x * this.m.a + this.moveDir.y * this.m.c + this.m.x;
        t.y = this.moveDir.x * this.m.b + this.moveDir.y * this.m.d + this.m.y;
        this.camera.target.x = this.camera.target.x + t.x * k;
        this.camera.target.y = this.camera.target.y + t.y * k;
    }
    // math_pow@620
    this.current.ax = this.current.ax + reg10 + 6.283185307179586 * 1 - math_pow(0.00001, dt);
    // math_pow@620
    this.current.ay = this.current.ay + reg20 + 6.283185307179586 * 1 - math_pow(0.00001, dt);
    // math_pow@620
    this.current.zoom = this.current.zoom + 1 - math_pow(0.00001, dt) * this.target.zoom - this.current.zoom;
    var d = this.zoomBounds.min + this.zoomBounds.max - this.zoomBounds.min * this.current.zoom;
    // math_cos@16700
    k = math_cos(this.current.ay);
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    this.camera.pos.x = this.camera.target.x + d * k * math_cos(this.current.ax);
    this.camera.pos.y = this.camera.target.y + d * k * math_sin(this.current.ax);
    this.camera.pos.z = this.camera.target.z + d * math_sin(this.current.ay);
    // update@4123
    this.camera.update();
  }

  function get_pitch(): Float {
    return this.current.ay;
  }

  function dragTo(y: Float, _: Float) {
    if (this.drag == null) {
      this.drag = {x: x, y: y};
    }
    this.target.ax = this.target.ax + x - this.drag.x * 0.004;
    this.target.ay = this.target.ay + y - this.drag.y * 0.004;
    this.target.ax = this.target.ax % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    this.target.ay = this.target.ay % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    this.drag.x = x;
    this.drag.y = y;
  }

  function stopDrag() {
    this.drag = null;
  }

  function zoom(_: Int) {
    var maxZoom = 1;
    var v = 0.05 + 0.15 * this.target.zoom / maxZoom;
    this.target.zoom = this.target.zoom + v * sign;
  }

  function updateMaxZoom() {
    var old.pos.x = this.camera.target.x;
    var old.pos.y = this.camera.target.y;
    var old.pos.z = this.camera.target.z;
    var old.currZoomRatio = this.current.zoom * this.zoomBounds.max - this.zoomBounds.min;
    var old.targetZoomRatio = this.target.zoom * this.zoomBounds.max - this.zoomBounds.min;
    // getShipBounds@14841
    var b = this.editor.getShipBounds();
    if (b.xMin <= b.xMax) {
      if (b.yMin <= b.yMax) {
      }
    }
    // scaleCenter@4262
    b.scaleCenter(2);
    // center@15273
    this.center(true);
    this.target.zoom = 1;
    this.current.zoom = 1;
    this.zoomBounds.max = $Const.EditorMaxZoom;
    // update@15264
    this.update(0);
    var limit = $Const.EditorMaxZoomLimit;
    while (!this.boundsInFrustum(b)) {
      // boundsInFrustum@15270
      this.zoomBounds.max++;
      this.zoomBounds.max = this.zoomBounds.max;
      // update@15264
      this.update(0);
      if (this.zoomBounds.max > limit) {
        this.zoomBounds.max = limit;
        break;
      }
    }
    this.current.zoom = old.currZoomRatio / this.zoomBounds.max - this.zoomBounds.min;
    this.target.zoom = old.targetZoomRatio / this.zoomBounds.max - this.zoomBounds.min;
    // moveTo@15275
    moveTo(this, old.pos.x, old.pos.y, old.pos.z, true);
    // update@15264
    this.update(0);
  }

  function boundsInFrustum(_: h3d.col.Bounds): Bool {
    // inFrustum@15271
    if (this.inFrustum(new h3d.VectorImpl@664(b.xMin, b.yMin, b.zMin))) {
      // inFrustum@15271
      if (this.inFrustum(new h3d.VectorImpl@664(b.xMax, b.yMin, b.zMin))) {
        // inFrustum@15271
        if (this.inFrustum(new h3d.VectorImpl@664(b.xMin, b.yMax, b.zMin))) {
          // inFrustum@15271
          if (this.inFrustum(new h3d.VectorImpl@664(b.xMax, b.yMax, b.zMin))) {
            // inFrustum@15271
            if (this.inFrustum(new h3d.VectorImpl@664(b.xMin, b.yMin, b.zMax))) {
              // inFrustum@15271
              if (this.inFrustum(new h3d.VectorImpl@664(b.xMax, b.yMin, b.zMax))) {
                // inFrustum@15271
                if (this.inFrustum(new h3d.VectorImpl@664(b.xMin, b.yMax, b.zMax))) {
                  // inFrustum@15271
                }
              }
            }
          }
        }
      }
    }
    if (this.inFrustum(new h3d.VectorImpl@664(b.xMax, b.yMax, b.zMax))) {
    }
    return false;
  }

  function inFrustum(_: h3d.VectorImpl): Bool {
    // hasPoint@4207
    return this.camera.frustum.hasPoint(p);
  }

  function reset() {
    // applyTo@13370
    this.res.applyTo(this.camera);
    var v.x = this.camera.pos.x - this.camera.target.x;
    var v.y = this.camera.pos.y - this.camera.target.y;
    var v.z = this.camera.pos.z - this.camera.target.z;
    // math_atan2@16707
    var ax = math_atan2(v.y, v.x);
    // math_sqrt@15808
    var d = math_sqrt(v.x * v.x + v.y * v.y);
    // math_atan2@16707
    var ay = math_atan2(v.z, d);
    this.target = {ax: ax, ay: ay, zoom: 0.5};
    // obj_copy@16411
    this.current = obj_copy(this.target);
    this.moveDir = new h2d.col.PointImpl@447(0, 0);
    // localToGlobal@3900
    var pos = this.editor.modelContainer.localToGlobal(null);
    var game = $Game._inst;
    if (game.s3d.x != game.s3d.x - pos.x) {
      if (true) {
        game.s3d.flags = game.s3d.flags || 1;
      } else {
        game.s3d.flags = game.s3d.flags && 1 ^ -1;
      }
      if (true) {
        if (game.s3d.flags && 131072 != 0) {
          game.s3d.flags = game.s3d.flags || 262144;
        }
      }
    }
    game.s3d.x = game.s3d.x - pos.x;
    if (game.s3d.y != game.s3d.y - pos.y) {
      if (true) {
        game.s3d.flags = game.s3d.flags || 1;
      } else {
        game.s3d.flags = game.s3d.flags && 1 ^ -1;
      }
      if (true) {
        if (game.s3d.flags && 131072 != 0) {
          game.s3d.flags = game.s3d.flags || 262144;
        }
      }
    }
    game.s3d.y = game.s3d.y - pos.y;
    if (game.s3d.z != game.s3d.z - pos.z) {
      if (true) {
        game.s3d.flags = game.s3d.flags || 1;
      } else {
        game.s3d.flags = game.s3d.flags && 1 ^ -1;
      }
      if (true) {
        if (game.s3d.flags && 131072 != 0) {
          game.s3d.flags = game.s3d.flags || 262144;
        }
      }
    }
    game.s3d.z = game.s3d.z - pos.z;
    // getRotationQuat@3952
    // toEuler@4353
    var a = this.editor.modelContainer.getRotationQuat().toEuler();
    // setRotation@3948
    game.s3d.setRotation(-a.x, -a.y, -a.z);
    this.camera.up = new h3d.VectorImpl@664(0, 0, 1);
    this.camera.target.x = 0;
    this.camera.target.y = 0;
    this.camera.target.z = 0;
    d = this.zoomBounds.min + this.zoomBounds.max - this.zoomBounds.min * this.current.zoom;
    // math_cos@16700
    var k = math_cos(this.current.ay);
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    this.camera.pos.x = this.camera.target.x + d * k * math_cos(this.current.ax);
    this.camera.pos.y = this.camera.target.y + d * k * math_sin(this.current.ax);
    this.camera.pos.z = this.camera.target.z + d * math_sin(this.current.ay);
  }

  function center(_: other) {
    if (immediate == null) {
    }
    // getShipBounds@14841
    var c.x = this.editor.getShipBounds().xMin + this.editor.getShipBounds().xMax * 0.5;
    var c.y = this.editor.getShipBounds().yMin + this.editor.getShipBounds().yMax * 0.5;
    var c.z = this.editor.getShipBounds().zMin + this.editor.getShipBounds().zMax * 0.5;
    // moveTo@15275
    moveTo(this, c.x, c.y, c.z, false);
  }

  function move(dy: Float, _: Float) {
    var speed = $Const.CameraSpeed;
    this.moveDir.x = speed * dx;
    this.moveDir.y = speed * dy;
  }

  function moveTo(y: Float, z: Float, immediate: Float, _: other) {
    if (immediate == null) {
    }
    if (false) {
      this.camera.target.x = x;
      this.camera.target.y = y;
      this.camera.target.z = z;
    } else {
      this.moveTarget = new h3d.VectorImpl@664(x, y, z);
    }
  }

  function getTranslateAxis(): Int {
    // math_sqrt@15808
    var _this.x = this.camera.target.x - this.camera.pos.x * 1 / math_sqrt(0);
    var _this.y = this.camera.target.y - this.camera.pos.y * 1 / math_sqrt(0);
    var _this.z = this.camera.target.z - this.camera.pos.z * 1 / math_sqrt(0);
    var axis = 2;
    _this.x = 0;
    _this.y = 0;
    _this.z = 1;
    // fmt@18094
    var max = -fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    max = fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    _this.x = 0;
    _this.y = 1;
    _this.z = 0;
    // fmt@18094
    var v = -fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    v = fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    max = v;
    axis = 1;
    _this.x = 1;
    _this.y = 0;
    _this.z = 0;
    // fmt@18094
    v = -fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    v = fmt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    axis = 0;
    return axis;
  }
}

class ui.input.editor.$CameraManager extends hl.Class {

  dynamic function __constructor__(editor: hrt.prefab.l3d.Camera, _: ui.input.editor.EditorController) {
    this.m = new h2d.col.Matrix@1353();
    this.res = res;
    this.editor = editor;
    // get_game@15263
    this.camera = this.get_game().s3d.camera;
    this.zoomBounds = {max: $Const.EditorMaxZoom, min: $Const.EditorMinZoom};
    // reset@15272
    this.reset();
  }
}

