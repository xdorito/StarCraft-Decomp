// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Hud extends h2d.ObjectFollower {
  var alphaTarget: Float;
  var firstFrame: Bool;
  var isGalaxy: Bool;
  var : other;
  static var FADE_IN_SPEED: Float;
  static var FADE_OUT_SPEED: Float;
  static var ref: domkit.CompHud;

  static function __constructor__(obj: ui.comp.Hud, ui: h3d.scene.Object, _: ui.BaseUI) {
    this.firstFrame = true;
    this.alphaTarget = -1;
    // __constructor__@11056
    __constructor__(this, obj, ui.rootHuds);
    this.isGalaxy = ui.isGalaxy;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud", null);
    }
    this.horizontalAlign = [unknown enum variant];
    this.verticalAlign = [unknown enum variant];
  }

  function get_height(): Float {
    if (this.isGalaxy) {
      return this.offsetX;
    }
    return this.offsetZ;
  }

  function set_height(_: Float): Float {
    if (this.isGalaxy) {
      this.offsetX = -v;
    } else {
      this.offsetZ = v;
    }
    return v;
  }

  function get_fadeInSpeed(): Float {
    return ui.comp.$Hud.FADE_IN_SPEED;
  }

  function get_fadeOutSpeed(): Float {
    return ui.comp.$Hud.FADE_OUT_SPEED;
  }

  function sync(_: h2d.RenderContext) {
    if (this.depthMask) {
      // getScene@3101
      var s2d = this.getScene();
      this.posChanged = true;
      this.posChanged = true;
      this.scaleY = s2d.height / 1080;
      this.scaleX = s2d.height / 1080;
    }
    // sync@11054
    this.sync(ctx);
    if (this.alphaTarget != this.alpha) {
      if (this.firstFrame) {
        this.alpha = this.alphaTarget;
      } else {
        this.alpha = this.alphaTarget;
        this.alpha = this.alphaTarget;
      }
    }
    // set_visible@3102
    this.firstFrame = false;
  }

  function addShaderRec(_: hxsl.Shader) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var addRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = addRec;
    // closure : <none>@24137
    if (addRec.length <= 0) {
      // __expand@84
      addRec.__expand(0);
    }
    addRec.array[0] = (o: other, _: h2d.Object) -> {
      // check@14
      var d = if (h2d.$Drawable.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (d != null) {
        // addShader@3336
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          var c = null;
        }
        c = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](c);
      }
    };
    if (addRec.length <= 0) {
    }
    addRec.array[0](this);
  }
}

class ui.comp.$Hud extends hl.Class {
  var FADE_IN_SPEED: Float;
  var FADE_OUT_SPEED: Float;
  var ref: domkit.CompHud;

  dynamic function __constructor__(ui: h3d.scene.Object, _: ui.BaseUI) {
    this.firstFrame = true;
    this.alphaTarget = -1;
    // __constructor__@11056
    __constructor__(this, obj, ui.rootHuds);
    this.isGalaxy = ui.isGalaxy;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud", null);
    }
    this.horizontalAlign = [unknown enum variant];
    this.verticalAlign = [unknown enum variant];
  }
}

static function <none>(o: other, _: h2d.Object) {
  // check@14
  var d = if (h2d.$Drawable.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (d != null) {
    // addShader@3336
  }
  while (reg1.children.length > 0) {
    reg12++;
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](c);
  }
}

