// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ColorPicker extends ui.Window {
  var color: Int;
  var xScale: Int;
  var colors: ui.comp.Element;
  var colorsBitmap: h2d.Bitmap;
  var circle: h2d.Flow;
  var circleBitmap: h2d.Bitmap;
  var colorBitmapPreview: h2d.Bitmap;
  var colorBitmap: h2d.Bitmap;
  var saturationSelect: ui.comp.Slider;
  var validateBtn: ui.comp.Button;
  var cancelBtn: ui.comp.Button;
  static var ref: domkit.CompColorPicker;

  dynamic function onCancel() {}

  dynamic function onValidate() {}

  dynamic function onChange() {}

  static function hslToInt(c: other): Int {
    // hslToRgb@15751
    // rgbToInt@15748
    return rgbToInt(hslToRgb(c));
  }

  static function intToHsl(c: Int): other {
    // intToRgb@15746
    // rgbToHsl@15750
    return rgbToHsl(intToRgb(c));
  }

  static function rgbToHsl(c: other): other {
    var r = c.r / 255;
    var g = c.g / 255;
    var b = c.b / 255;
    var max = g;
    max = r;
    var min = reg5;
    min = max;
    var h = 0;
    var s = 0;
    var l = max + min * 0.5;
    if (max != min) {
      var d = max - min;
    }
    s = d / max + min;
    if (max == min) {
    }
    h = reg7 - reg7 / d + 0;
    h = if (max == reg7) {
      reg7 - min / d + 2;
    } else {
      min - reg7 / d + 4;
    };
    h = h / 6;
    return {h: h, l: l, s: s};
  }

  static function __constructor__(color: ui.win.ColorPicker, _: other) {
    if (this.onValidate == null) {
      // closure : onValidate@15734
      this.onValidate = this.onValidate;
    }
    if (this.onChange == null) {
      // closure : onChange@15735
      this.onChange = this.onChange;
    }
    if (this.onCancel == null) {
      // closure : onCancel@15736
      this.onCancel = this.onCancel;
    }
    this.xScale = 6;
    if (color == null) {
      color = 16777215;
    } else {
      // initColor@15732
      this.initColor(color);
    }
    // __constructor__@10257
    __constructor__(this);
  }

  static function rgbToInt(c: other): Int {
    return c.r << 16 + c.g << 8 + c.b;
  }

  static function intToRgb(c: Int): other {
    return {b: c && 255, g: c && 65280 >> 8, r: c && 16711680 >> 16};
  }

  static function hslToRgb(c: other): other {
    if (c.s == 0) {
      var g = c.l;
      var b = g;
      var r = b;
    } else {
      var q = c.l * 1 + c.s;
      q = c.l + c.s - c.l * c.s;
      var p = 2 * c.l - q;
      r = p;
      g = reg7;
      b = reg9;
    }
    return {b: b * 255, g: g * 255, r: r * 255};
  }

  function initColor(_: Int) {
    // intToRgb@15746
    var c = intToRgb(v);
    var m = 0;
    if (c.r > m) {
      m = c.r;
    }
    if (c.g > m) {
      m = c.g;
    }
    if (c.b > m) {
      m = c.b;
    }
    // rgbToInt@15748
    c = rgbToInt(c);
    this.color = c;
  }

  function init() {
    // init@10236
    this.init();
    this.colors = null;
    this.colorsBitmap = null;
    this.circle = null;
    this.circleBitmap = null;
    this.colorBitmapPreview = null;
    this.colorBitmap = null;
    this.saturationSelect = null;
    this.validateBtn = null;
    this.cancelBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-picker", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-picker", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "colors"});
    this.colors = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "colorsBitmap"});
    this.colorsBitmap = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "circle"});
    this.circle = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "circleBitmap"});
    this.circleBitmap = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-preview"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "colorBitmapPreview"});
    this.colorBitmapPreview = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "colorBitmap"});
    this.colorBitmap = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = 256;
    alloc_array([missing expr], 2)[1] = 25;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("slider", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "saturationSelect"});
    this.saturationSelect = tmp.obj;
    // set_minValue@15635
    // set_maxValue@15636
    // set_value@15640
    // closure : applySaturation@15743
    tmp.obj.onChange = this.applySaturation;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Ok";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "validateBtn"});
    this.validateBtn = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Cancel";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "cancelBtn"});
    this.cancelBtn = tmp.obj;
    // initCircle@15737
    this.initCircle();
    // set_enableInteractive@8338
    this.interactive.propagateEvents = false;
    // closure : <none>@20263
    this.colors.interactive.onPush = this.<none>;
    // closure : <none>@20265
    this.colors.interactive.onMove = (e: hxd.Event) -> {
    };
    // closure : <none>@20266
    this.colors.interactive.onClick = this.<none>;
    // set_visible@3102
    // closure : <none>@20267
    this.validateBtn.onClick = this.<none>;
    // closure : <none>@20268
    this.cancelBtn.onClick = this.<none>;
    // initTiles@15745
    this.initTiles();
    // getValue@15738
    // fromColor@8485
    // set_tile@10266
  }

  function initCircle() {
    // loadCache@11798
    // toTile@7803
    // set_tile@10266
    while (1536 > 0) {
      var x = 0;
      x++;
      while (256 > 0) {
        var y = 0;
        y++;
        // getColorFromPos@15744
        // rgbToInt@15748
        if (rgbToInt(this.getColorFromPos(x, y)) == this.color) {
          this.circle.posChanged = true;
          this.circle.x = x / this.xScale;
          this.circle.posChanged = true;
          this.circle.y = y;
          return;
        }
      }
    }
  }

  function getValue(): Int {
    // intToRgb@15746
    var c = intToRgb(this.color);
    // rgbToHsl@15750
    var hsl = rgbToHsl(c);
    // get_value@15639
    hsl.s = this.saturationSelect.get_value();
    // hslToRgb@15751
    // rgbToInt@15748
    return rgbToInt(hslToRgb(hsl));
  }

  function setColor(y: other, _: other) {
    x = if (x == null) {
      -1;
    } else {
      x;
    };
    y = if (y == null) {
      -1;
    } else {
      y;
    };
    // math_floor@619
    // math_floor@619
    // getColorFromPos@15744
    // rgbToInt@15748
    this.color = rgbToInt(this.getColorFromPos(math_floor(x * this.xScale), math_floor(y)));
    this.circle.posChanged = true;
    this.circle.x = x;
    this.circle.posChanged = true;
    this.circle.y = y;
    // updatePreview@15742
    this.updatePreview();
    // updateSlider@15741
    this.updateSlider();
    this.onChange();
  }

  function updateBitmap() {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    // get_value@15639
    // colorSaturate@4190
    m.colorSaturate(this.saturationSelect.get_value() - 1);
    // set_filter@3095
  }

  function updateSlider() {
    // intToRgb@15746
    var c = intToRgb(this.color);
    // rgbToHsl@15750
    var hsl = rgbToHsl(c);
    // alloc@2929
    var pxs = alloc(256, 25, [unknown enum variant]);
    while (256 > 0) {
      var x = 0;
      x++;
      hsl.s = x / 255;
      // hslToRgb@15751
      var col = hslToRgb(hsl);
      while (25 > 0) {
        var y = 0;
        y++;
        var off = x + y * 256 * 4;
        // math_round@16697
        // set@352
        pxs.bytes.set(off, math_round(col.r));
        // math_round@16697
        // set@352
        pxs.bytes.set(off + 1, math_round(col.g));
        // math_round@16697
        // set@352
        pxs.bytes.set(off + 2, math_round(col.b));
        // set@352
        pxs.bytes.set(off + 3, 255);
      }
    }
    // fromPixels@8489
    var t = fromPixels(pxs);
    if (this.saturationSelect.tilesBg.length <= 0) {
      // __expand@84
      this.saturationSelect.tilesBg.__expand(0);
    }
    this.saturationSelect.tilesBg.array[0] = t;
    if (this.saturationSelect.tilesBg.length <= 1) {
      // __expand@84
      this.saturationSelect.tilesBg.__expand(1);
    }
    this.saturationSelect.tilesBg.array[1] = t;
    this.saturationSelect.slide.tile = t;
  }

  function updatePreview() {
    // getValue@15738
    // fromColor@8485
    // set_tile@10266
  }

  function applySaturation() {
    // updatePreview@15742
    this.updatePreview();
    // updateSlider@15741
    this.updateSlider();
    this.onChange();
  }

  function getColorFromPos(y: Int, _: Int): other {
    var c = {b: 0, g: 0, r: 0};
    // math_floor@619
    var p = math_floor(x / 256);
    x = x % 256;
    switch (p) {
      default:
        c.r = 0;
        c.g = 0;
        c.b = 0;
      case 0:
        c.r = 255;
        c.g = x;
        c.b = 0;
      case 1:
        c.r = 255 - x;
        c.g = 255;
        c.b = 0;
      case 2:
        c.r = 0;
        c.g = 255;
        c.b = x;
      case 3:
        c.r = 0;
        c.g = 255 - x;
        c.b = 255;
      case 4:
        c.r = x;
        c.g = 0;
        c.b = 255;
      case 5:
        c.r = 255;
        c.g = 0;
        c.b = 255 - x;
    }
    if (y <= 127) {
      var yNorm = y / 127;
      // math_round@16697
      c.r = math_round(c.r * yNorm + 255 * 1 - yNorm);
      // math_round@16697
      c.g = math_round(c.g * yNorm + 255 * 1 - yNorm);
      // math_round@16697
      c.b = math_round(c.b * yNorm + 255 * 1 - yNorm);
    } else {
      yNorm = y - 127 / 128;
      // math_round@16697
      c.r = math_round(c.r * 1 - yNorm);
      // math_round@16697
      c.g = math_round(c.g * 1 - yNorm);
      // math_round@16697
      c.b = math_round(c.b * 1 - yNorm);
    }
    return c;
  }

  function initTiles() {
    // alloc@2929
    var pxs = alloc(1536, 256, [unknown enum variant]);
    while (1536 > 0) {
      var x = 0;
      x++;
      while (256 > 0) {
        var y = 0;
        y++;
        var off = x + y * 256 * 6 * 4;
        // getColorFromPos@15744
        var c = this.getColorFromPos(x, y);
        // set@352
        pxs.bytes.set(off, c.r);
        // set@352
        pxs.bytes.set(off + 1, c.g);
        // set@352
        pxs.bytes.set(off + 2, c.b);
        // set@352
        pxs.bytes.set(off + 3, 255);
      }
    }
    // fromPixels@8489
    var t = fromPixels(pxs);
    t.width = t.width / this.xScale;
    // set_tile@10266
    // setColor@15739
    this.setColor(null, null);
  }
}

class ui.win.$ColorPicker extends hl.Class {
  var ref: domkit.CompColorPicker;

  dynamic function hslToInt(): Int {
    // hslToRgb@15751
    // rgbToInt@15748
    return rgbToInt(hslToRgb(c));
  }

  dynamic function intToHsl(): other {
    // intToRgb@15746
    // rgbToHsl@15750
    return rgbToHsl(intToRgb(c));
  }

  dynamic function rgbToHsl(): other {
    var r = c.r / 255;
    var g = c.g / 255;
    var b = c.b / 255;
    var max = g;
    max = r;
    var min = reg5;
    min = max;
    var h = 0;
    var s = 0;
    var l = max + min * 0.5;
    if (max != min) {
      var d = max - min;
    }
    s = d / max + min;
    if (max == min) {
    }
    h = reg7 - reg7 / d + 0;
    h = if (max == reg7) {
      reg7 - min / d + 2;
    } else {
      min - reg7 / d + 4;
    };
    h = h / 6;
    return {h: h, l: l, s: s};
  }

  dynamic function __constructor__(_: other) {
    if (this.onValidate == null) {
      // closure : onValidate@15734
      this.onValidate = this.onValidate;
    }
    if (this.onChange == null) {
      // closure : onChange@15735
      this.onChange = this.onChange;
    }
    if (this.onCancel == null) {
      // closure : onCancel@15736
      this.onCancel = this.onCancel;
    }
    this.xScale = 6;
    if (color == null) {
      color = 16777215;
    } else {
      // initColor@15732
      this.initColor(color);
    }
    // __constructor__@10257
    __constructor__(this);
  }

  dynamic function rgbToInt(): Int {
    return c.r << 16 + c.g << 8 + c.b;
  }

  dynamic function intToRgb(): other {
    return {b: c && 255, g: c && 65280 >> 8, r: c && 16711680 >> 16};
  }

  dynamic function hslToRgb(): other {
    if (c.s == 0) {
      var g = c.l;
      var b = g;
      var r = b;
    } else {
      var q = c.l * 1 + c.s;
      q = c.l + c.s - c.l * c.s;
      var p = 2 * c.l - q;
      r = p;
      g = reg7;
      b = reg9;
    }
    return {b: b * 255, g: g * 255, r: r * 255};
  }
}

static function <none>(e: ui.win.ColorPicker, _: hxd.Event) {
  var relX = if (reg1.kind == [unknown enum variant]) {
    0;
  } else {
    relX = e.colorsBitmap.tile.width - 1;
    reg1.relX - e.colorsBitmap.absX;
  };
  var relY = 0;
  relY = e.colorsBitmap.tile.height - 1;
  relY = reg1.relY - e.colorsBitmap.absY;
  // setColor@15739
  e.setColor(relX, relY);
  if (reg1.kind == [unknown enum variant]) {
    // getScene@3101
    // stopCapture@3188
    e.colors.interactive.getScene().stopCapture();
  }
}

static function <none>(e: ui.win.ColorPicker, _: hxd.Event) {
  if (reg1.button != 0) {
    return;
  }
  // setColor@15739
  e.setColor(reg1.relX, reg1.relY);
  // getScene@3101
  // closure : <none>@20264
  // startCapture@3187
  e.colors.interactive.getScene().startCapture(e.<none>, null, null);
}

static function <none>(e: hxd.Event) {}

static function <none>(e: ui.win.ColorPicker, _: hxd.Event) {
  // setColor@15739
  e.setColor(reg1.relX, reg1.relY);
}

static function <none>(_: ui.win.ColorPicker) {
  reg0.onValidate();
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

static function <none>(_: ui.win.ColorPicker) {
  reg0.onCancel();
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

