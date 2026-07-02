// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$Camera extends hl.Class {

  dynamic function __constructor__(_: h2d.Scene) {
    if (this.layerVisible == null) {
      // closure : layerVisible@3284
      this.layerVisible = this.layerVisible;
    }
    this.followRotation = false;
    this.posChanged = true;
    this.x = 0;
    this.posChanged = true;
    this.y = 0;
    this.posChanged = true;
    this.scaleX = 1;
    this.posChanged = true;
    this.scaleY = 1;
    this.posChanged = true;
    this.rotation = 0;
    this.posChanged = true;
    this.anchorX = 0;
    this.posChanged = true;
    this.anchorY = 0;
    this.viewX = 0;
    this.viewY = 0;
    this.viewW = 1;
    this.viewH = 1;
    this.visible = true;
    if (scene != null) {
      // addCamera@3171
      scene.addCamera(this, null);
    }
  }
}

class h2d.Camera {
  var x: Float;
  var y: Float;
  var scaleX: Float;
  var scaleY: Float;
  var rotation: Float;
  var clipViewport: Bool;
  var anchorX: Float;
  var anchorY: Float;
  var visible: Bool;
  var follow: h2d.Object;
  var followRotation: Bool;
  var posChanged: Bool;
  var viewX: Float;
  var viewY: Float;
  var viewW: Float;
  var viewH: Float;
  var matA: Float;
  var matB: Float;
  var matC: Float;
  var matD: Float;
  var absX: Float;
  var absY: Float;
  var invDet: Float;
  var scene: h2d.Scene;

  dynamic function layerVisible(_: Int): Bool {
    return true;
  }

  static function __constructor__(scene: h2d.Camera, _: h2d.Scene) {
    if (this.layerVisible == null) {
      // closure : layerVisible@3284
      this.layerVisible = this.layerVisible;
    }
    this.followRotation = false;
    this.posChanged = true;
    this.x = 0;
    this.posChanged = true;
    this.y = 0;
    this.posChanged = true;
    this.scaleX = 1;
    this.posChanged = true;
    this.scaleY = 1;
    this.posChanged = true;
    this.rotation = 0;
    this.posChanged = true;
    this.anchorX = 0;
    this.posChanged = true;
    this.anchorY = 0;
    this.viewX = 0;
    this.viewY = 0;
    this.viewW = 1;
    this.viewH = 1;
    this.visible = true;
    if (scene != null) {
      // addCamera@3171
      scene.addCamera(this, null);
    }
  }

  function remove() {
    if (this.scene != null) {
      // removeCamera@3172
      this.scene.removeCamera(this);
    }
  }

  function enter(_: h2d.RenderContext) {
    // pushCamera@3253
    ctx.pushCamera(this);
    if (this.clipViewport) {
      var old = ctx.inFilter;
      ctx.inFilter = null;
      // pushRenderZone@3262
      pushRenderZone(ctx, this.viewX * this.scene.width, this.viewY * this.scene.height, this.viewW * this.scene.width, this.viewH * this.scene.height);
      ctx.inFilter = old;
    }
  }

  function exit(_: h2d.RenderContext) {
    if (this.clipViewport) {
      var old = ctx.inFilter;
      ctx.inFilter = null;
      // popRenderZone@3263
      ctx.popRenderZone();
      ctx.inFilter = old;
    }
    // popCamera@3254
    ctx.popCamera();
  }

  function sync(force: h2d.RenderContext, _: other) {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    if (this.scene == null) {
      return;
    }
    if (this.follow != null) {
      this.posChanged = true;
      this.x = this.follow.absX;
      this.posChanged = true;
      this.y = this.follow.absY;
      if (this.followRotation) {
        this.posChanged = true;
        this.rotation = -this.follow.rotation;
      }
    }
    if (!this.posChanged) {
    }
    if (force) {
      if (this.rotation == 0) {
        this.matA = this.scaleX;
        this.matB = 0;
        this.matC = 0;
        this.matD = this.scaleY;
      } else {
        // math_cos@16700
        var cr = math_cos(this.rotation);
        // math_sin@16701
        var sr = math_sin(this.rotation);
        this.matA = this.scaleX * cr;
        this.matB = this.scaleX * sr;
        this.matC = this.scaleY * -sr;
        this.matD = this.scaleY * cr;
      }
      // math_round@16697
      this.absX = math_round(-this.x * this.matA + this.y * this.matC + this.scene.width * this.anchorX * this.viewW + this.scene.width * this.viewX);
      // math_round@16697
      this.absY = math_round(-this.x * this.matB + this.y * this.matD + this.scene.height * this.anchorY * this.viewH + this.scene.height * this.viewY);
      this.invDet = 1 / this.matA * this.matD - this.matB * this.matC;
      this.posChanged = false;
    }
  }

  function setScale(y: Float, _: Float) {
    this.posChanged = true;
    this.scaleX = x;
    this.posChanged = true;
    this.scaleY = y;
  }

  function scale(y: Float, _: Float) {
    this.posChanged = true;
    this.scaleX = this.scaleX * x;
    this.posChanged = true;
    this.scaleY = this.scaleY * y;
  }

  function setPosition(y: Float, _: Float) {
    this.posChanged = true;
    this.x = x;
    this.posChanged = true;
    this.y = y;
  }

  function move(dy: Float, _: Float) {
    this.posChanged = true;
    this.x = this.x + dx;
    this.posChanged = true;
    this.y = this.y + dy;
  }

  function rotate(_: Float) {
    this.posChanged = true;
    this.rotation = this.rotation + angle;
  }

  function setAnchor(y: Float, _: Float) {
    this.posChanged = true;
    this.anchorX = x;
    this.posChanged = true;
    this.anchorY = y;
  }

  function setViewport(y: other, w: other, h: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    w = if (w == null) {
      0;
    } else {
      w;
    };
    h = if (h == null) {
      0;
    } else {
      h;
    };
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_floor@619
    this.viewX = math_floor(x) / this.scene.width;
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_floor@619
    this.viewY = math_floor(y) / this.scene.height;
    if (w == 0) {
    }
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_ceil@621
    this.viewW = math_ceil(w) / this.scene.width;
    if (h == 0) {
    }
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_ceil@621
    this.viewH = math_ceil(h) / this.scene.height;
  }

  function setRawViewport(y: other, w: other, h: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    h = if (h == null) {
      1;
    } else {
      h;
    };
    this.viewX = x;
    this.viewY = y;
    this.viewW = w;
    this.viewH = h;
    this.posChanged = true;
  }

  function screenXToCamera(my: Float, _: Float): Float {
    return mx - this.scene.offsetX / this.scene.viewportScaleX - this.absX * this.matD - my - this.scene.offsetY / this.scene.viewportScaleY - this.absY * this.matC * this.invDet;
  }

  function screenYToCamera(my: Float, _: Float): Float {
    return -mx - this.scene.offsetX / this.scene.viewportScaleX - this.absX * this.matB + my - this.scene.offsetY / this.scene.viewportScaleY - this.absY * this.matA * this.invDet;
  }

  function cameraXToScreen(my: Float, _: Float): Float {
    return mx * this.matA + my * this.matC + this.absX * this.scene.viewportScaleX + this.scene.offsetX;
  }

  function cameraYToScreen(my: Float, _: Float): Float {
    return mx * this.matB + my * this.matD + this.absY * this.scene.viewportScaleY + this.scene.offsetY;
  }

  function sceneXToCamera(my: Float, _: Float): Float {
    return mx - this.absX * this.matD - my - this.absY * this.matC * this.invDet;
  }

  function sceneYToCamera(my: Float, _: Float): Float {
    return -mx - this.absX * this.matB + my - this.absY * this.matA * this.invDet;
  }

  function cameraXToScene(my: Float, _: Float): Float {
    return mx * this.matA + my * this.matC + this.absX;
  }

  function cameraYToScene(my: Float, _: Float): Float {
    return mx * this.matB + my * this.matD + this.absY;
  }

  function eventToCamera(_: hxd.Event) {
    var x = e.relX - this.scene.offsetX / this.scene.viewportScaleX - this.absX;
    var y = e.relY - this.scene.offsetY / this.scene.viewportScaleY - this.absY;
    e.relX = x * this.matD - y * this.matC * this.invDet;
    e.relY = -x * this.matB + y * this.matA * this.invDet;
  }

  function screenToCamera(_: h2d.col.PointImpl) {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    var x = pt.x - this.scene.offsetX / this.scene.viewportScaleX - this.absX;
    var y = pt.y - this.scene.offsetY / this.scene.viewportScaleY - this.absY;
    pt.x = x * this.matD - y * this.matC * this.invDet;
    pt.y = -x * this.matB + y * this.matA * this.invDet;
  }

  function cameraToScreen(_: h2d.col.PointImpl) {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    var x = pt.x;
    var y = pt.y;
    pt.x = x * this.matA + y * this.matC + this.absX * this.scene.viewportScaleX + this.scene.offsetX;
    pt.y = x * this.matB + y * this.matD + this.absY * this.scene.viewportScaleY + this.scene.offsetY;
  }

  function sceneToCamera(_: h2d.col.PointImpl) {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    var x = pt.x - this.absX;
    var y = pt.y - this.absY;
    pt.x = x * this.matD - y * this.matC * this.invDet;
    pt.y = -x * this.matB + y * this.matA * this.invDet;
  }

  function cameraToScene(_: h2d.col.PointImpl) {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    var x = pt.x;
    var y = pt.y;
    pt.x = x * this.matA + y * this.matC + this.absX;
    pt.y = x * this.matB + y * this.matD + this.absY;
  }

  function checkScene() {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
  }

  function set_x(_: Float): Float {
    this.posChanged = true;
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    this.posChanged = true;
    this.y = v;
    return v;
  }

  function set_scaleX(_: Float): Float {
    this.posChanged = true;
    this.scaleX = v;
    return v;
  }

  function set_scaleY(_: Float): Float {
    this.posChanged = true;
    this.scaleY = v;
    return v;
  }

  function set_rotation(_: Float): Float {
    this.posChanged = true;
    this.rotation = v;
    return v;
  }

  function get_viewportX(): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    return this.viewX * this.scene.width;
  }

  function set_viewportX(_: Float): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_floor@619
    this.viewX = math_floor(v) / this.scene.width;
    return v;
  }

  function get_viewportY(): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    return this.viewY * this.scene.height;
  }

  function set_viewportY(_: Float): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_floor@619
    this.viewY = math_floor(v) / this.scene.height;
    return v;
  }

  function get_viewportWidth(): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    return this.viewW * this.scene.width;
  }

  function set_viewportWidth(_: Float): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_ceil@621
    this.viewW = math_ceil(v) / this.scene.width;
    return v;
  }

  function get_viewportHeight(): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    return this.viewH * this.scene.height;
  }

  function set_viewportHeight(_: Float): Float {
    if (this.scene == null) {
      // thrown@23
      throw thrown("This method requires Camera to be added to the Scene")
    }
    this.posChanged = true;
    // math_ceil@621
    this.viewH = math_ceil(v) / this.scene.height;
    return v;
  }

  function set_anchorX(_: Float): Float {
    this.posChanged = true;
    this.anchorX = v;
    return v;
  }

  function set_anchorY(_: Float): Float {
    this.posChanged = true;
    this.anchorY = v;
    return v;
  }
}

