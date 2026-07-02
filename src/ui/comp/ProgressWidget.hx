// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.ProgressWidget extends ui.comp.Element {
  var shader: shaders.ProgressShader;
  var backgroundShader: shaders.ProgressShader;
  var delayedShader: shaders.ProgressShader;
  var overShader: shaders.ProgressShader;
  var mirrorShader: shaders.utils.MirrorShader;
  var progress: Float;
  var overProgress: Float;
  var previousProgress: Float;
  var elementCount: Int;
  var previewColor: Int;
  var progressColor: Int;
  var changeColor: Int;
  var delayedColor: Int;
  var overProgressColor: Int;
  var progressGradientColor: h2d.Tile;
  var indexMask: h2d.Tile;
  var continuousPower: Float;
  var continuous: Bool;
  var inversed: Bool;
  var flipX: Bool;
  var flipY: Bool;
  var delaySpeed: Float;
  var delayStart: Float;
  var fromProgress: Float;
  var progressFeedbackDelay: Float;
  var delayState: other;
  var backgroundImg: h2d.Bitmap;
  var delayedImg: h2d.Bitmap;
  var image: h2d.Bitmap;
  var overImage: h2d.Bitmap;
  static var ref: domkit.CompProgressWidget;

  static function __constructor__(parent: ui.comp.ProgressWidget, _: h2d.Object) {
    this.delayState = [unknown enum variant];
    this.delayStart = 0.5;
    this.delaySpeed = 0.5;
    this.elementCount = 10;
    this.previousProgress = 0;
    this.overProgress = 0;
    this.progress = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.backgroundImg = null;
    this.delayedImg = null;
    this.image = null;
    this.overImage = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "backgroundImg"});
    this.backgroundImg = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "delayedImg"});
    this.delayedImg = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "image"});
    this.image = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "overImage"});
    this.overImage = tmp4.obj;
    // set_visible@3102
    // set_visible@3102
    this.shader = new shaders.ProgressShader@2238(this.elementCount);
    this.backgroundShader = new shaders.ProgressShader@2238(this.elementCount);
    this.mirrorShader = new shaders.utils.MirrorShader@2239();
    // addShader@3336
    // addShader@3336
    // addShader@3336
    // addShader@3336
  }

  function set_inversed(_: Bool): Bool {
    this.inversed = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      this.shader.inversed__ = v;
    }
    return v;
  }

  function set_continuous(_: Bool): Bool {
    this.continuous = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      this.shader.continuous__ = v;
    }
    return v;
  }

  function set_continuousPower(_: Float): Float {
    this.continuousPower = v;
    if (this.shader != null) {
      this.shader.continuousPower__ = v;
    }
    return v;
  }

  function addDelayedFeedback() {
    this.delayedShader = new shaders.ProgressShader@2238(this.elementCount);
    this.delayedShader.elementCount__ = this.elementCount;
    this.delayedShader.progress__ = this.progress;
    this.delayedShader.constModified = true;
    if (this.delayedColor != 0) {
    }
    this.delayedShader.useFillColor__ = false;
    this.delayedShader.fillColor__.x = this.delayedColor >> 16 && 255 / 255;
    this.delayedShader.fillColor__.y = this.delayedColor >> 8 && 255 / 255;
    this.delayedShader.fillColor__.z = this.delayedColor && 255 / 255;
    // addShader@3336
    // addShader@3336
    // set_visible@3102
  }

  function addOverFeedback() {
    this.overShader = new shaders.ProgressShader@2238(this.elementCount);
    this.overShader.elementCount__ = this.elementCount;
    this.overShader.progress__ = this.overProgress;
    this.overShader.constModified = true;
    if (this.overProgressColor != 0) {
    }
    this.overShader.useFillColor__ = false;
    this.overShader.fillColor__.x = this.overProgressColor >> 16 && 255 / 255;
    this.overShader.fillColor__.y = this.overProgressColor >> 8 && 255 / 255;
    this.overShader.fillColor__.z = this.overProgressColor && 255 / 255;
    // addShader@3336
    // addShader@3336
    // set_visible@3102
  }

  function set_flipX(_: Bool): Bool {
    this.flipX = v;
    if (this.mirrorShader != null) {
      this.mirrorShader.constModified = true;
      this.mirrorShader.MIRROR_U__ = v;
    }
    return v;
  }

  function set_flipY(_: Bool): Bool {
    this.flipY = v;
    if (this.mirrorShader != null) {
      this.mirrorShader.constModified = true;
      this.mirrorShader.MIRROR_V__ = v;
    }
    return v;
  }

  function set_progress(_: Float): Float {
    if (this.progress != v) {
      if (this.delayedShader != null) {
        if (this.delayState == [unknown enum variant]) {
          this.fromProgress = this.progress;
          this.delayedShader.progress__ = this.progress;
          this.delayState = [unknown enum variant];
        }
        if (this.delayState == [unknown enum variant]) {
          this.progressFeedbackDelay = this.delayStart;
        }
      }
      this.progress = v;
      if (this.shader != null) {
        this.shader.progress__ = v;
      }
    }
    return v;
  }

  function set_overProgress(_: Float): Float {
    this.overProgress = v;
    if (this.overShader == null) {
      // addOverFeedback@13925
      this.addOverFeedback();
    }
    this.overShader.progress__ = v;
    if (v != 0) {
    }
    // set_visible@3102
    if (v != 1) {
    }
    // set_visible@3102
    return v;
  }

  function set_elementCount(_: Int): Int {
    this.elementCount = v;
    if (this.shader != null) {
      this.shader.elementCount__ = v;
    }
    if (this.backgroundShader != null) {
      this.backgroundShader.elementCount__ = v;
    }
    if (this.delayedShader != null) {
      this.delayedShader.elementCount__ = v;
    }
    if (this.overShader != null) {
      this.overShader.elementCount__ = v;
    }
    return v;
  }

  function set_previewColor(_: Int): Int {
    this.previewColor = v;
    if (this.backgroundShader != null) {
      this.backgroundShader.constModified = true;
      if (v != 0) {
      }
      this.backgroundShader.useBackgroundColor__ = false;
      this.backgroundShader.backgroundColor__.x = this.previewColor >> 16 && 255 / 255;
      this.backgroundShader.backgroundColor__.y = this.previewColor >> 8 && 255 / 255;
      this.backgroundShader.backgroundColor__.z = this.previewColor && 255 / 255;
    }
    return v;
  }

  function set_progressColor(_: Int): Int {
    this.progressColor = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      if (v != 0) {
      }
      this.shader.useFillColor__ = false;
      this.shader.fillColor__.x = this.progressColor >> 16 && 255 / 255;
      this.shader.fillColor__.y = this.progressColor >> 8 && 255 / 255;
      this.shader.fillColor__.z = this.progressColor && 255 / 255;
    }
    return v;
  }

  function set_changeColor(_: Int): Int {
    this.changeColor = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      if (v != 0) {
      }
      this.shader.useChangeColor__ = false;
      this.shader.changeColor__.x = this.changeColor >> 16 && 255 / 255;
      this.shader.changeColor__.y = this.changeColor >> 8 && 255 / 255;
      this.shader.changeColor__.z = this.changeColor && 255 / 255;
    }
    return v;
  }

  function set_delayedColor(_: Int): Int {
    this.delayedColor = v;
    if (this.delayedShader == null) {
      // addDelayedFeedback@13924
      this.addDelayedFeedback();
    }
    if (this.delayedShader != null) {
      this.delayedShader.constModified = true;
      if (v != 0) {
      }
      this.delayedShader.useFillColor__ = false;
      this.delayedShader.fillColor__.x = this.delayedColor >> 16 && 255 / 255;
      this.delayedShader.fillColor__.y = this.delayedColor >> 8 && 255 / 255;
      this.delayedShader.fillColor__.z = this.delayedColor && 255 / 255;
    }
    return v;
  }

  function set_overProgressColor(_: Int): Int {
    this.overProgressColor = v;
    if (this.overShader != null) {
      this.overShader.constModified = true;
      if (v != 0) {
      }
      this.overShader.useFillColor__ = false;
      this.overShader.fillColor__.x = this.overProgressColor >> 16 && 255 / 255;
      this.overShader.fillColor__.y = this.overProgressColor >> 8 && 255 / 255;
      this.overShader.fillColor__.z = this.overProgressColor && 255 / 255;
    }
    return v;
  }

  function set_progressGradientColor(_: h2d.Tile): h2d.Tile {
    this.progressGradientColor = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      if (v != null) {
      }
      this.shader.useGradientColor__ = false;
      if (v != null) {
      }
      this.shader.gradientFill__ = null;
    }
    return v;
  }

  function set_indexMask(_: h2d.Tile): h2d.Tile {
    this.indexMask = v;
    if (this.shader != null) {
      this.shader.constModified = true;
      if (v != null) {
      }
      this.shader.useIndexMask__ = false;
      if (v != null) {
      }
      this.shader.indexMask__ = null;
    }
    return v;
  }

  function setProgressToElement(_: Int) {
    if (0 > n) {
      n = 0;
    } else {
      if (n > this.elementCount) {
        n = this.elementCount;
      }
    }
    // set_progress@13928
  }

  function ceilProgress(_: Float) {
    // math_ceil@621
    // setProgressToElement@13938
    this.setProgressToElement(math_ceil(v * this.elementCount));
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    if (this.delayState == [unknown enum variant]) {
      this.progressFeedbackDelay = this.progressFeedbackDelay - ctx.elapsedTime;
      this.delayState = [unknown enum variant];
    }
    if (this.delayState == [unknown enum variant]) {
      this.fromProgress = this.fromProgress - this.delaySpeed * ctx.elapsedTime;
    }
    this.delayedShader.progress__ = this.fromProgress;
    this.delayState = [unknown enum variant];
  }
}

class ui.comp.$ProgressWidget extends hl.Class {
  var ref: domkit.CompProgressWidget;

  dynamic function __constructor__(_: h2d.Object) {
    this.delayState = [unknown enum variant];
    this.delayStart = 0.5;
    this.delaySpeed = 0.5;
    this.elementCount = 10;
    this.previousProgress = 0;
    this.overProgress = 0;
    this.progress = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.backgroundImg = null;
    this.delayedImg = null;
    this.image = null;
    this.overImage = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "backgroundImg"});
    this.backgroundImg = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "delayedImg"});
    this.delayedImg = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "image"});
    this.image = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "overImage"});
    this.overImage = tmp4.obj;
    // set_visible@3102
    // set_visible@3102
    this.shader = new shaders.ProgressShader@2238(this.elementCount);
    this.backgroundShader = new shaders.ProgressShader@2238(this.elementCount);
    this.mirrorShader = new shaders.utils.MirrorShader@2239();
    // addShader@3336
    // addShader@3336
    // addShader@3336
    // addShader@3336
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ProgressWidget {
  return new ui.comp.ProgressWidget@2237(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressWidget, v: Bool) {
  // set_inversed@13921
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_elementCount@13930
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressWidget, v: Float) {
  // set_progress@13928
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressWidget, v: Float) {
  // set_overProgress@13929
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_previewColor@13931
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_progressColor@13932
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_changeColor@13933
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_delayedColor@13934
}

static function <none>(o: ui.comp.ProgressWidget, v: Int) {
  // set_overProgressColor@13935
}

static function <none>(o: ui.comp.ProgressWidget, v: h2d.Tile) {
  // set_progressGradientColor@13936
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressWidget, v: h2d.Tile) {
  // set_indexMask@13937
}

static function <none>(o: ui.comp.ProgressWidget, v: Float) {
  // set_continuousPower@13923
}

static function <none>(o: ui.comp.ProgressWidget, v: Bool) {
  // set_continuous@13922
}

static function <none>(o: ui.comp.ProgressWidget, v: Bool) {
  // set_flipX@13926
}

static function <none>(o: ui.comp.ProgressWidget, v: Bool) {
  // set_flipY@13927
}

static function <none>(o: ui.comp.ProgressWidget, v: Float) {
  o.delaySpeed = v;
}

static function <none>(o: ui.comp.ProgressWidget, v: Float) {
  o.delayStart = v;
}

