// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class h2d.domkit.CustomParser>

class h2d.domkit.$CustomParser extends hl.Class {
  var NULL_BG: other;

  dynamic function adjustSdfParams() {}

  dynamic function __constructor__() {
    // __constructor__@8593
    __constructor__(this);
    this.defaultColor = -1;
  }
}

class h2d.domkit.$ObjectComp extends hl.Class {
  var _: Bool;
  var ref: domkit.CompObject;

  dynamic function set_minWidth(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.minWidth = v;
    }
  }

  dynamic function set_marginLeft(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingLeft = v;
    }
  }

  dynamic function set_autoSize(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeWidth = v;
      p.autoSizeHeight = v;
    }
  }

  dynamic function set_filterSmooth(b: Bool) {
    if (o.filter != null) {
      o.filter.smooth = b;
    }
  }

  dynamic function set_offset(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      if (v == null) {
      }
      p.offsetX = v.x;
      if (v == null) {
      }
      p.offsetY = v.y;
    }
  }

  dynamic function set_minHeight(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.minHeight = v;
    }
  }

  dynamic function set_offsetX(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.offsetX = v;
    }
  }

  dynamic function __constructor__() {
    this.marginBottom = 0;
    this.marginTop = 0;
    this.marginRight = 0;
    this.marginLeft = 0;
    this.blend = [unknown enum variant];
    this.scaleY = 1;
    this.scaleX = 1;
    this.visible = true;
    this.alpha = 1;
  }

  dynamic function set_margin(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      if (v == null) {
        p.paddingBottom = 0;
        p.paddingTop = 0;
        p.paddingRight = 0;
        p.paddingLeft = 0;
      } else {
        p.paddingLeft = v.left;
        p.paddingRight = v.right;
        p.paddingTop = v.top;
        p.paddingBottom = v.bottom;
      }
    }
  }

  dynamic function set_autoSizeHeight(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeHeight = v;
    }
  }

  dynamic function set_filter(f: h2d.filter.Filter) {
    // set_filter@3095
  }

  dynamic function set_align(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      if (v == null) {
      }
      p.horizontalAlign = v.h;
      if (v == null) {
      }
      p.verticalAlign = v.v;
    }
  }

  dynamic function set_offsetY(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.offsetY = v;
    }
  }

  dynamic function set_scale(v: other) {
    if (v != null) {
      o.posChanged = true;
      o.scaleX = v.x;
      o.posChanged = true;
      o.scaleY = v.y;
    } else {
      o.posChanged = true;
      o.scaleX = 1;
      o.posChanged = true;
      o.scaleY = 1;
    }
  }

  dynamic function set_blend(b: other) {
    o.blendMode = b;
  }

  dynamic function set_marginTop(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingTop = v;
    }
  }

  dynamic function set_marginBottom(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingBottom = v;
    }
  }

  dynamic function set_visible(v: Bool) {}

  dynamic function set_position(v: Bool) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      // set_isAbsolute@11079
    }
  }

  dynamic function set_marginRight(v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingRight = v;
    }
  }

  dynamic function getFlowProps(): h2d.FlowProperties {
    // check@14
    var p = if (h2d.$Flow.check(o.parent)) {
      o.parent;
    } else {
      null;
    };
    if (p == null) {
      return null;
    }
    // getProperties@8284
    return p.getProperties(o);
  }

  dynamic function updateComponentId() {
    // toString@18093
    p.obj.name = toString(p.id);
  }

  dynamic function set_rotation(v: Float) {
    o.posChanged = true;
    o.rotation = v * $Math.PI / 180;
  }

  dynamic function set_valign(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.verticalAlign = v;
    }
  }

  dynamic function set_forceLineBreak(v: Bool) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.lineBreak = v;
    }
  }

  dynamic function set_halign(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.horizontalAlign = v;
    }
  }

  dynamic function set_autoSizeWidth(v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeWidth = v;
    }
  }
}

class h2d.domkit.$FlowComp extends hl.Class {
  var ref: domkit.CompFlow;

  dynamic function set_layout(v: other) {
    // set_layout@8287
  }

  dynamic function set_hspacing(v: Int) {
    // set_horizontalSpacing@8336
  }

  dynamic function set_backgroundTilePosY(y: Int) {
    // setTilePosY@18464
    // set_backgroundTile@8342
  }

  dynamic function set_contentValign(a: other) {
    // set_verticalAlign@8292
  }

  dynamic function set_contentAlign(v: other) {
    if (v == null) {
      // set_verticalAlign@8292
      // set_horizontalAlign@8290
    } else {
      // set_horizontalAlign@8290
      // set_verticalAlign@8292
    }
  }

  dynamic function set_backgroundTile(t: h2d.Tile) {
    // set_backgroundTile@8342
  }

  dynamic function set_propagate(b: Bool) {
    if (o.interactive == null) {
      // set_enableInteractive@8338
    }
    o.interactive.propagateEvents = b;
    if (b) {
      // set_cursor@3757
    } else {
      if (o.interactive.cursor == null) {
        // set_cursor@3757
      }
    }
  }

  dynamic function set_reverse(v: Bool) {
    // set_reverse@8297
  }

  dynamic function set_vertical(v: Bool) {
    if (v) {
    }
    // set_layout@8287
  }

  dynamic function set_vspacing(v: Int) {
    // set_verticalSpacing@8337
  }

  dynamic function set_padding(v: other) {
    if (v == null) {
      // set_padding@8301
    } else {
      // set_paddingLeft@8311
      // set_paddingRight@8312
      // set_paddingTop@8313
      // set_paddingBottom@8314
    }
  }

  dynamic function set_minHeight(v: other) {
    // set_minHeight@8335
  }

  dynamic function set_height(v: other) {
    // set_maxHeight@8332
    // set_minHeight@8335
  }

  dynamic function set_background(v: other) {
    if (v == null) {
      // set_backgroundTile@8342
      // set_borderHeight@8346
      // set_borderWidth@8343
    } else {
      // set_backgroundTile@8342
      // set_borderLeft@8344
      // set_borderTop@8347
      // set_borderRight@8345
      // set_borderBottom@8348
    }
  }

  dynamic function set_spacing(v: other) {
    if (v == null) {
      // set_verticalSpacing@8337
      // set_horizontalSpacing@8336
    } else {
      // set_horizontalSpacing@8336
      // set_verticalSpacing@8337
    }
  }

  dynamic function __constructor__() {
    this.backgroundAlpha = 1;
    // __constructor__@18282
    __constructor__(this);
  }

  dynamic function set_overflow(v: other) {
    // set_overflow@8295
    if (v == [unknown enum variant]) {
      if (o.scrollBar.dom == null) {
        // create@3841
        o.scrollBar.dom = create("flow", o.scrollBar, null);
        // addClass@3794
        o.scrollBar.dom.addClass("scrollbar");
      }
      if (o.scrollBarCursor.dom == null) {
        // create@3841
        o.scrollBarCursor.dom = create("flow", o.scrollBarCursor, null);
        // addClass@3794
        o.scrollBarCursor.dom.addClass("cursor");
      }
    }
  }

  dynamic function set_horizontal(v: other) {
    // set_layout@8287
  }

  dynamic function set_backgroundRepeat(v: Bool) {
    if (o.background != null) {
      // set_tileCenter@11155
      // set_tileBorders@11154
    }
  }

  dynamic function set_stack(v: Bool) {
    if (v) {
    }
    // set_layout@8287
  }

  dynamic function set_fillWidth(v: Bool) {}

  dynamic function set_scrollWheelSpeed(v: Float) {
    o.scrollWheelSpeed = v;
  }

  dynamic function set_contentHalign(a: other) {
    // set_horizontalAlign@8290
  }

  dynamic function set_inlineBlock(v: Bool) {
    o.isInline = !v;
  }

  dynamic function set_backgroundId(id: Bool) {
    if (o.backgroundTile == null) {
      if (!id) {
        return;
      }
      // fromColor@8485
      // set_backgroundTile@8342
    }
    var bg = o.background;
    if (bg.dom != null) {
    }
    if (false != id) {
      if (id) {
        // create@3841
      }
      bg.dom = null;
    }
  }

  dynamic function set_cursor(c: other) {
    if (o.interactive == null) {
      // set_enableInteractive@8338
    }
    // set_cursor@3757
  }

  dynamic function set_minWidth(v: other) {}

  dynamic function set_backgroundTilePosX(x: Int) {
    // setTilePosX@18462
    // set_backgroundTile@8342
  }

  dynamic function set_backgroundTilePos(pos: other) {
    // setTilePos@18460
    // set_backgroundTile@8342
  }

  dynamic function set_fillHeight(v: Bool) {
    // set_fillHeight@8316
  }

  dynamic function set_backgroundAlpha(v: Float) {
    var bg = o.background;
    if (bg == null) {
      return;
    }
    bg.alpha = v;
  }

  dynamic function set_backgroundSmooth(v: other) {
    var bg = o.background;
    if (bg == null) {
      return;
    }
    bg.smooth = v;
  }

  dynamic function set_width(v: other) {
    // set_maxWidth@8331
  }
}

class h2d.domkit.$DrawableComp extends hl.Class {
  var ref: domkit.CompDrawable;

  dynamic function set_tint(v: h3d.Vector4Impl) {
    if (v != null) {
      o.color.x = v.x;
      o.color.y = v.y;
      o.color.z = v.z;
      o.color.w = v.w;
    } else {
      o.color.x = 1;
      o.color.y = 1;
      o.color.z = 1;
      o.color.w = 1;
    }
  }

  dynamic function set_colorAdjust(v: other) {
    // adjustColor@3331
    o.adjustColor(v);
  }

  dynamic function __constructor__() {
    // __constructor__@18282
    __constructor__(this);
  }
}

class h2d.domkit.$BitmapComp extends hl.Class {
  var ref: domkit.CompBitmap;

  dynamic function set_src(t: h2d.Tile) {
    if (t == null) {
      // fromColor@8485
    }
    // set_tile@10266
  }

  dynamic function set_srcPosY(y: Int) {
    // setTilePosY@18464
    // set_tile@10266
  }

  dynamic function setTileFlipX(b: Bool): h2d.Tile {
    if (t == null) {
      return null;
    }
    var xFlip = true;
    xFlip = false;
    if (xFlip != b) {
      // clone@8474
      t = t.clone();
      var tmp = t.u;
      t.u = t.u2;
      t.u2 = tmp;
    }
    return t;
  }

  dynamic function create(): h2d.Bitmap {
    return new h2d.Bitmap@1107([missing expr], parent);
  }

  dynamic function set_srcFlipY(b: Bool) {
    // setTileFlipY@18786
    // set_tile@10266
  }

  dynamic function set_srcPos(pos: other) {
    // setTilePos@18460
    // set_tile@10266
  }

  dynamic function set_srcFlipX(b: Bool) {
    // setTileFlipX@18784
    // set_tile@10266
  }

  dynamic function setTilePos(pos: other): h2d.Tile {
    if (t == null) {
      return null;
    }
    if (pos == null) {
      new dynobj@10325()["p"] = 0;
      pos = new dynobj@10325();
    }
    var tex = t.innerTex;
    // clone@8474
    t = t.clone();
    if (pos.y == null) {
      // math_ceil@621
      // math_floor@619
    }
    if (math_ceil(t.width + t.x) - math_floor(t.x) == tex.width) {
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      t.setPosition(0, pos.p * math_ceil(t.height + t.y) - math_floor(t.y));
    } else {
      // math_ceil@621
      // math_floor@619
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      t.setPosition(pos.p * math_ceil(t.width + t.x) - math_floor(t.x), pos.y * math_ceil(t.height + t.y) - math_floor(t.y));
    }
    return t;
  }

  dynamic function setTileFlipY(b: Bool): h2d.Tile {
    if (t == null) {
      return null;
    }
    var yFlip = true;
    yFlip = false;
    if (yFlip != b) {
      // clone@8474
      t = t.clone();
      var tmp = t.v;
      t.v = t.v2;
      t.v2 = tmp;
    }
    return t;
  }

  dynamic function __constructor__() {
    // __constructor__@18776
    __constructor__(this);
  }

  dynamic function set_height(v: other) {
    // set_height@10265
  }

  dynamic function setTilePosX(x: Int): h2d.Tile {
    if (t == null) {
      return null;
    }
    // clone@8474
    t = t.clone();
    // math_ceil@621
    // math_floor@619
    // math_floor@619
    // setPosition@8469
    t.setPosition(x * math_ceil(t.width + t.x) - math_floor(t.x), math_floor(t.y));
    return t;
  }

  dynamic function setTilePosY(y: Int): h2d.Tile {
    if (t == null) {
      return null;
    }
    // clone@8474
    t = t.clone();
    // math_floor@619
    // math_ceil@621
    // math_floor@619
    // setPosition@8469
    t.setPosition(math_floor(t.x), y * math_ceil(t.height + t.y) - math_floor(t.y));
    return t;
  }

  dynamic function set_width(v: other) {
    // set_width@10264
  }

  dynamic function set_srcPosX(x: Int) {
    // setTilePosX@18462
    // set_tile@10266
  }
}

class h2d.domkit.$TextComp extends hl.Class {
  var ref: domkit.CompText;

  dynamic function set_font(v: h2d.Font) {
    if (v == null) {
    }
  }

  dynamic function set_lineBreak(v: Bool) {
    // set_lineBreak@8380
  }

  dynamic function set_textShadow(v: other) {
    t.dropShadow = v;
  }

  dynamic function create(): h2d.Text {
    return new h2d.Text@1108(get(), parent);
  }

  dynamic function set_color(v: other) {
    if (v == null) {
    }
  }

  dynamic function __constructor__() {
    this.textAlign = [unknown enum variant];
    this.lineSpacing = 0;
    this.letterSpacing = 0;
    // __constructor__@18776
    __constructor__(this);
  }
}

class h2d.domkit.$HtmlTextComp extends hl.Class {
  var ref: domkit.CompHtmlText;

  dynamic function set_tags(tags: hl.types.ArrayObj) {
    // defineHtmlTags@8413
    o.defineHtmlTags(tags);
  }

  dynamic function set_propagateInteractiveNode(v: Bool) {
    // set_propagateInteractiveNode@8430
  }

  dynamic function __constructor__() {
    // __constructor__@20287
    __constructor__(this);
  }

  dynamic function create(): h2d.HtmlText {
    return new h2d.HtmlText@1117(get(), parent);
  }

  dynamic function set_condenseWhite(v: Bool) {
    // set_condenseWhite@8429
  }
}

class h2d.domkit.$ScaleGridComp extends hl.Class {
  var ref: domkit.CompScaleGrid;

  dynamic function create(): h2d.ScaleGrid {
    return new h2d.ScaleGrid@1091([missing expr], 0, 0, null, null, parent);
  }

  dynamic function set_width(v: Float) {
    // set_width@11158
  }

  dynamic function set_tileBorders(v: Bool) {
    // set_tileBorders@11154
  }

  dynamic function set_borderScale(v: Float) {
    // set_borderScale@11157
  }

  dynamic function set_height(v: Float) {
    // set_height@11159
  }

  dynamic function set_ignoreScale(v: Bool) {
    // set_ignoreScale@11156
  }

  dynamic function set_tileCenter(v: Bool) {
    // set_tileCenter@11155
  }

  dynamic function __constructor__() {
    // __constructor__@18776
    __constructor__(this);
  }
}

class h2d.domkit.$InputComp extends hl.Class {
  var ref: domkit.CompInput;

  dynamic function set_cursor(t: h2d.Tile) {
    o.cursorTile = t;
  }

  dynamic function set_width(v: other) {
    o.inputWidth = v;
  }

  dynamic function __constructor__() {
    // __constructor__@20287
    __constructor__(this);
  }

  dynamic function set_edit(b: Bool) {
    o.canEdit = b;
  }

  dynamic function set_backgroundColor(col: other) {
    // set_backgroundColor@12361
  }

  dynamic function set_selection(t: h2d.Tile) {
    o.selectionTile = t;
  }

  dynamic function create(): h2d.TextInput {
    return new h2d.TextInput@2054(get(), parent);
  }

  dynamic function set_multiline(b: Bool) {
    o.multiline = b;
  }
}

class h2d.domkit.$MaskComp extends hl.Class {
  var ref: domkit.CompMask;

  dynamic function create(): h2d.Mask {
    return new h2d.Mask@5099(0, 0, parent);
  }

  dynamic function __constructor__() {
    // __constructor__@18282
    __constructor__(this);
  }
}

class h2d.domkit.$VideoComp extends hl.Class {
  var ref: domkit.CompVideo;

  dynamic function __constructor__() {
    // __constructor__@18776
    __constructor__(this);
  }

  dynamic function set_loop(v: Bool) {
    // set_loop@22375
  }

  dynamic function create(): h2d.Video {
    return new h2d.Video@5601(parent);
  }

  dynamic function set_src(v: hxd.res.Resource) {
    // loadResource@22378
    o.loadResource(v, null);
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Object {
  return new h2d.Object@425(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other): Dynamic {
  return reg0(reg1);
}

static function <none>(o: h2d.Object, v: Float) {
  o.posChanged = true;
  o.x = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: h2d.Object, v: Float) {
  o.posChanged = true;
  o.y = v;
}

static function <none>(o: h2d.Object, v: Float) {
  o.alpha = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: h2d.Object, v: Float) {
  o.posChanged = true;
  o.scaleX = v;
}

static function <none>(o: h2d.Object, v: Float) {
  o.posChanged = true;
  o.scaleY = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: other): other {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: other): Int {
  return reg0(reg1);
}

static function <none>(_: Function, _: other): Dynamic {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: other): Dynamic {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Flow {
  return new h2d.Flow@1073(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  // parseAuto@8583
  return v.1.parseAuto(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  // parseAuto@8583
  return v.1.parseAuto(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: h2d.Flow, v: other) {
  // set_maxWidth@8331
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: h2d.Flow, v: other) {
  // set_maxHeight@8332
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: other): other {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseAuto@8583
  return v.1.parseAuto(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: h2d.Flow, v: other) {
  // set_debug@8291
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: h2d.Flow, v: Bool) {
  // set_multiline@8296
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: h2d.Flow, v: Int) {
  // set_paddingLeft@8311
}

static function <none>(o: h2d.Flow, v: Int) {
  // set_paddingRight@8312
}

static function <none>(o: h2d.Flow, v: Int) {
  // set_paddingTop@8313
}

static function <none>(o: h2d.Flow, v: Int) {
  // set_paddingBottom@8314
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Drawable {
  return new h2d.Drawable@432(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(v: other, _: other): other {
  // parseAuto@8583
  return v.1.parseAuto(v.0, reg1);
}

static function <none>(o: h2d.Drawable, v: other) {
  o.smooth = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other, _: Float): other {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: h2d.Drawable, v: Bool) {
  // set_tileWrap@3326
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Bitmap {
  // create@18778
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseAuto@8583
  return v.1.parseAuto(v.0.<none>, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseAuto@8583
  return v.1.parseAuto(v.0.<none>, reg1);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Text {
  // create@20282
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: h2d.Text, v: Int) {
  // set_letterSpacing@8378
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: h2d.Text, v: Int) {
  // set_lineSpacing@8379
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: h2d.Text, v: other) {
  if (v != null) {
  }
  // set_maxWidth@8397
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: h2d.Text, v: other) {
  // set_textAlign@8377
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: other): other {
  return reg0(reg1);
}

static function <none>(_: Function, _: other, _: other, _: Float): other {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.HtmlText {
  // create@20290
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.ScaleGrid {
  // create@22702
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.TextInput {
  // create@24289
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseAuto@8583
  return v.1.parseAuto(v.0, reg1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Mask {
  // create@24638
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: h2d.Mask, v: Int) {
  o.width = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: h2d.Mask, v: Int) {
  o.height = v;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): h2d.Video {
  // create@27552
  return create(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(): Bool {
  // closure : updateComponentId@18281
  domkit.$Properties.updateComponentId = (p: domkit.Properties) -> {
    // toString@18093
    p.obj.name = toString(p.id);
  };
  return true;
}

