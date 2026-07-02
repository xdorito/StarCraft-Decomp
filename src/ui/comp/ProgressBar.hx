// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ui.comp.ProgressBar>

class ui.comp.$ProgressBar extends hl.Class {
  var ref: domkit.CompProgressBar;

  dynamic function __constructor__(value: other, max: other, parent: other, _: h2d.Object) {
    if (this.onOver == null) {
      // closure : onOver@8668
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@8669
      this.onOut = this.onOut;
    }
    this.pulseMinPreview = true;
    this.showText = true;
    this.showMax = false;
    if (style == null) {
      style = [unknown enum variant];
    }
    if (max != null) {
    }
    // set_max@8688
    // set_value@8689
    this.style = style;
    // __constructor__@8666
    __constructor__(this, parent);
    this.progress = null;
    this.plusPreview = null;
    this.bar = null;
    this.minusPreview = null;
    this.over = null;
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress"});
    this.progress = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "plus-preview"});
    this.plusPreview = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bar"});
    this.bar = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "minus-preview"});
    this.minusPreview = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "over"});
    this.over = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "text"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp7.obj;
    // string@388
    // __add__@21
    // toLowerCase@1
    // setClassKind@3806
    this.dom.setClassKind("style", "" + string(style).toLowerCase());
    // update@8686
    this.update();
    // delayedUpdate@8667
    this.delayedUpdate();
  }
}

class ui.comp.$ProgressBarElement extends hl.Class {
  var ref: domkit.CompProgressBarElement;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.fill = fill;
    // __constructor__@8666
    __constructor__(this, parent);
    this.previewBackground = null;
    this.progressBackground = null;
    this.previewBorder = null;
    this.progressBorder = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-bar-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-bar-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "preview-background"});
    this.previewBackground = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress-background"});
    this.progressBackground = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "preview-border"});
    this.previewBorder = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress-border"});
    this.progressBorder = tmp.obj;
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
  }
}

class ui.comp.ProgressBarElement extends ui.comp.Element {
  var progressColor: Int;
  var progressBorderColor: Int;
  var previewColor: Int;
  var previewBorderColor: Int;
  var tileMargin: Int;
  var fill: other;
  var progress: Float;
  var max: Float;
  var preview: Float;
  var maxPreview: Float;
  var previewBackground: h2d.Bitmap;
  var progressBackground: h2d.Bitmap;
  var previewBorder: h2d.Bitmap;
  var progressBorder: h2d.Bitmap;
  static var ref: domkit.CompProgressBarElement;

  static function __constructor__(fill: ui.comp.ProgressBarElement, parent: other, _: h2d.Object) {
    this.fill = fill;
    // __constructor__@8666
    __constructor__(this, parent);
    this.previewBackground = null;
    this.progressBackground = null;
    this.previewBorder = null;
    this.progressBorder = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-bar-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-bar-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "preview-background"});
    this.previewBackground = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress-background"});
    this.progressBackground = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "preview-border"});
    this.previewBorder = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress-border"});
    this.progressBorder = tmp.obj;
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
  }

  function set_progressColor(_: Int): Int {
    this.progressColor = c;
    return c;
  }

  function set_progressBorderColor(_: Int): Int {
    this.progressBorderColor = c;
    return c;
  }

  function set_previewColor(_: Int): Int {
    this.previewColor = c;
    return c;
  }

  function set_previewBorderColor(_: Int): Int {
    this.previewBorderColor = c;
    return c;
  }

  function set_tileMargin(_: Int): Int {
    this.tileMargin = m;
    // update@26097
    this.update();
    return this.tileMargin;
  }

  function setProgress(max: Float, preview: other, maxPreview: other, _: other) {
    max = if (max == null) {
      1;
    } else {
      max;
    };
    preview = if (preview == null) {
      0;
    } else {
      preview;
    };
    maxPreview = if (maxPreview == null) {
      0;
    } else {
      maxPreview;
    };
    val = 0;
    val = max;
    if (this.progress == val) {
      if (this.max == val) {
        if (this.preview == preview) {
          if (this.maxPreview == maxPreview) {
            return;
          }
        }
      }
    }
    this.progress = val;
    this.max = val;
    this.preview = preview;
    this.maxPreview = maxPreview;
    // update@26097
    this.update();
  }

  function update() {
    // setTileFill@26098
    // setTileFill@26098
    // setTileFill@26098
    // setTileFill@26098
    if (this.fill.constructorIndex == 0) {
      var c = new h3d.Vector4Impl@323(this.progressColor >> 16 && 255 * 0.00392156862745098, this.progressColor >> 8 && 255 * 0.00392156862745098, this.progressColor && 255 * 0.00392156862745098, this.progressColor >> 24 * 0.00392156862745098);
      c = new h3d.Vector4Impl@323(this.previewColor >> 16 && 255 * 0.00392156862745098, this.previewColor >> 8 && 255 * 0.00392156862745098, this.previewColor && 255 * 0.00392156862745098, this.previewColor >> 24 * 0.00392156862745098);
    }
  }

  function setTileFill(from: h2d.Bitmap, to: Float, _: Float): h2d.Tile {
    switch (this.fill.constructorIndex) {
      case 0:
        if (from != to) {
        }
        // set_visible@3102
      case 1:
        if (from == to) {
          // set_visible@3102
        } else {
          // set_visible@3102
          var width = this.progressBorder.tile.innerTex.width - this.tileMargin * 2;
          img.posChanged = true;
          img.x = from * width + this.tileMargin;
          // setSize@8470
          img.tile.setSize(width * to - from, img.tile.height);
        }
      case 2:
        if (from == to) {
          // set_visible@3102
        } else {
          // set_visible@3102
          var height = img.tile.innerTex.height - this.tileMargin * 2;
          img.posChanged = true;
          img.y = 1 - to * height - this.tileMargin;
          // setSize@8470
          img.tile.setSize(img.tile.width, height * to - from);
          // setPosition@8469
          img.tile.setPosition(img.tile.x, img.y + this.tileMargin);
        }
    }
    return img.tile;
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    // update@26097
    this.update();
  }
}

static function <none>(_: other) {
  // update@8686
  reg0.1.update();
  reg0.1.onAfterReflow = reg0.0;
  reg0.0();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ProgressBar {
  return new ui.comp.ProgressBar@1162(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_displayInt@8678
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_inversed@8679
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_addPreview@8677
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_showMax@8676
}

static function <none>(o: ui.comp.ProgressBar, v: <none>) {
  // set_suffix@8680
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_showText@8682
}

static function <none>(o: ui.comp.ProgressBar, v: Int) {
  // set_elementWidth@8674
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBar, v: Int) {
  // set_elementCount@8675
}

static function <none>(o: ui.comp.ProgressBar, v: Bool) {
  // set_small@8673
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ProgressBarElement {
  return new ui.comp.ProgressBarElement@17879(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBarElement, v: Int) {
  // set_previewColor@26093
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ProgressBarElement, v: Int) {
  // set_progressColor@26091
}

static function <none>(o: ui.comp.ProgressBarElement, v: Int) {
  // set_progressBorderColor@26092
}

static function <none>(o: ui.comp.ProgressBarElement, v: Int) {
  // set_previewBorderColor@26094
}

static function <none>(o: ui.comp.ProgressBarElement, v: Int) {
  // set_tileMargin@26095
}

