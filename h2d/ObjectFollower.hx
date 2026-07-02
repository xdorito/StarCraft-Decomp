// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.ObjectFollower extends h2d.Object {
  var follow: h3d.scene.Object;
  var pixelSnap: Bool;
  var followVisibility: Bool;
  var offsetX: Float;
  var offsetY: Float;
  var offsetZ: Float;
  var horizontalAlign: other;
  var verticalAlign: other;
  var depthMask: Bool;
  var depthBias: Float;
  var cameraRelative: Bool;
  var autoRemove: Bool;
  var zValue: Float;
  var outputScale: Float;
  var tmpPos: h3d.VectorImpl;
  var tmpSize: h2d.col.Bounds;

  static function __constructor__(obj: h2d.ObjectFollower, parent: h3d.scene.Object, _: h2d.Object) {
    this.tmpPos = new h3d.VectorImpl@664(0, 0, 0);
    this.outputScale = 1;
    this.zValue = 0;
    this.autoRemove = false;
    this.cameraRelative = false;
    this.depthBias = 0;
    this.depthMask = false;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.offsetZ = 0;
    this.offsetY = 0;
    this.offsetX = 0;
    this.followVisibility = false;
    this.pixelSnap = true;
    // __constructor__@3146
    __constructor__(this, parent);
    this.follow = obj;
  }

  function followObject() {
    if (this.follow == null) {
      if (this.autoRemove) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
      }
      return;
    }
    // getScene@3918
    var scene = this.follow.getScene();
    if (scene == null) {
      if (this.autoRemove) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
      }
      return;
    }
    // getRenderCamera@3983
    var camera = scene.getRenderCamera();
    // getScene@3101
    var s2d = this.getScene();
    var width = if (s2d == null) {
      h3d.$Engine.CURRENT.width;
    } else {
      s2d.width;
    };
    var height = if (s2d == null) {
      h3d.$Engine.CURRENT.height;
    } else {
      s2d.height;
    };
    // getAbsPos@3919
    var absPos = this.follow.getAbsPos();
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.z = if (this.cameraRelative) {
      var _this._11 = camera.mcam._11;
      var _this._12 = camera.mcam._12;
      var _this._13 = camera.mcam._13;
      var _this._14 = camera.mcam._14;
      var _this._21 = camera.mcam._21;
      var _this._22 = camera.mcam._22;
      var _this._23 = camera.mcam._23;
      var _this._24 = camera.mcam._24;
      var _this._31 = camera.mcam._31;
      var _this._32 = camera.mcam._32;
      var _this._33 = camera.mcam._33;
      var _this._34 = camera.mcam._34;
      var _this._41 = camera.mcam._41;
      var _this._42 = camera.mcam._42;
      var _this._43 = camera.mcam._43;
      var _this._44 = camera.mcam._44;
      _this._12 = _this._21;
      _this._21 = _this._12;
      _this._13 = _this._31;
      _this._31 = _this._13;
      _this._41 = _this._14;
      _this._23 = _this._32;
      _this._32 = _this._23;
      _this._42 = _this._24;
      _this._43 = _this._34;
      _this.x = this.offsetX;
      _this.y = this.offsetZ;
      _this.z = this.offsetY;
      _this.z = _this.x * _this._13 + _this.y * _this._23 + _this.z * _this._33;
      _this.x = _this.x * _this._11 + _this.y * _this._21 + _this.z * _this._31;
      _this.y = _this.x * _this._12 + _this.y * _this._22 + _this.z * _this._32;
      _this.x = absPos._41 + _this.x;
      _this.y = absPos._42 + _this.y;
      absPos._43 + _this.z;
    } else {
      _this.x = absPos._41 + this.offsetX;
      _this.y = absPos._42 + this.offsetY;
      absPos._43 + this.offsetZ;
    };
    // project@4135
    var p = project(camera, _this.x, _this.y, _this.z, width * this.outputScale, height * this.outputScale, null, this.tmpPos);
    this.zValue = p.z;
    if (this.horizontalAlign == [unknown enum variant]) {
    }
    if (this.verticalAlign != [unknown enum variant]) {
      if (this.tmpSize == null) {
        this.tmpSize = new h2d.col.Bounds@598();
      }
      var prev = this.follow;
      this.follow = null;
      // getSize@3090
      var b = this.getSize(this.tmpSize);
      this.follow = prev;
      var w = b.xMax - b.xMin;
      var h = b.yMax - b.yMin;
      switch (this.horizontalAlign.constructorIndex) {
        case 2:
          p.x = p.x - w;
        case 3:
          p.x = p.x - w * 0.5;
      }
      switch (this.verticalAlign.constructorIndex) {
        case 3:
          p.y = p.y - h * 0.5;
        case 4:
          p.y = p.y - h;
      }
    }
    if (this.pixelSnap) {
      // math_round@16697
      p.x = math_round(p.x);
      // math_round@16697
      p.y = math_round(p.y);
    }
    this.posChanged = true;
    this.x = p.x;
    this.posChanged = true;
    this.y = p.y;
    if (this.depthBias != 0) {
    } else {
      // math_sqrt@15808
    }
    var move.x = camera.pos.x - _this.x * 1 / math_sqrt(0);
    var move.y = camera.pos.y - _this.y * 1 / math_sqrt(0);
    var move.z = camera.pos.z - _this.z * 1 / math_sqrt(0);
    _this.x = _this.x + move.x * this.depthBias;
    _this.y = _this.y + move.y * this.depthBias;
    _this.z = _this.z + move.z * this.depthBias;
    // project@4135
    var p2 = project(camera, _this.x, _this.y, _this.z, width, height, null, this.tmpPos);
    this.zValue = p2.z;
  }

  function calcAbsPos() {
    // calcAbsPos@3120
    this.calcAbsPos();
    this.absX = this.x;
    this.absY = this.y;
  }

  function syncPos() {
    if (this.follow == null) {
      if (this.posChanged) {
        // calcAbsPos@11052
        this.calcAbsPos();
        while (this.children.length > 0) {
          if (this.children.length <= 0) {
            var c = null;
          }
          c = this.children.array[0];
          0++;
          c.posChanged = true;
        }
        this.posChanged = false;
      }
      return;
    }
    // followObject@11051
    this.followObject();
    // syncPos@3119
    this.syncPos();
  }

  function sync(_: h2d.RenderContext) {
    // followObject@11051
    this.followObject();
    // sync@3118
    this.sync(ctx);
  }

  function drawRec(_: h2d.RenderContext) {
    if (this.visible) {
      if (0 <= this.zValue) {
      }
    }
    if (this.followVisibility) {
      var parent = this.follow;
      while (parent != null) {
        if (parent.flags && 2 == 0) {
          return;
        }
        parent = parent.parent;
      }
    }
    if (!this.depthMask) {
      var prev = ctx.baseShader.zValue__;
      ctx.baseShader.zValue__ = this.zValue;
      // drawRec@3125
      this.drawRec(ctx);
      ctx.baseShader.zValue__ = prev;
      return;
    }
    // getScene@3918
    var scene = this.follow.getScene();
    // getRenderCamera@3983
    var camera = scene.getRenderCamera();
    var wantedMode = if (camera.reverseDepth) {
      [unknown enum variant];
    } else {
      [unknown enum variant];
    };
    prev = ctx.baseShader.zValue__;
    var prevMode = ctx.pass.depthTest;
    var prevWrite = ctx.pass.depthWrite;
    var prevClamp = ctx.pass.depthClamp;
    if (prevMode != wantedMode) {
      // depth@3468
      ctx.pass.depth(true, wantedMode, prevClamp);
      // selectMaterial@2530
      ctx.engine.selectMaterial(ctx.pass);
    }
    ctx.baseShader.zValue__ = this.zValue;
    // drawRec@3125
    this.drawRec(ctx);
    ctx.baseShader.zValue__ = prev;
    if (prevMode != wantedMode) {
      // depth@3468
      ctx.pass.depth(prevWrite, prevMode, reg18);
      // selectMaterial@2530
      ctx.engine.selectMaterial(ctx.pass);
    }
  }
}

class h2d.$ObjectFollower extends hl.Class {

  dynamic function __constructor__(parent: h3d.scene.Object, _: h2d.Object) {
    this.tmpPos = new h3d.VectorImpl@664(0, 0, 0);
    this.outputScale = 1;
    this.zValue = 0;
    this.autoRemove = false;
    this.cameraRelative = false;
    this.depthBias = 0;
    this.depthMask = false;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.offsetZ = 0;
    this.offsetY = 0;
    this.offsetX = 0;
    this.followVisibility = false;
    this.pixelSnap = true;
    // __constructor__@3146
    __constructor__(this, parent);
    this.follow = obj;
  }
}

