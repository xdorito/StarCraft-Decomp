// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Text extends h2d.Drawable {
  var font: h2d.Font;
  var text: <none>;
  var textColor: Int;
  var maxWidth: other;
  var dropShadow: other;
  var textAlign: other;
  var letterSpacing: Float;
  var lineSpacing: Float;
  var lineBreak: Bool;
  var glyphs: h2d.TileGroup;
  var needsRebuild: Bool;
  var trimTrailingSpaces: Bool;
  var currentText: <none>;
  var textChanged: Bool;
  var calcDone: Bool;
  var calcXMin: Float;
  var calcYMin: Float;
  var calcWidth: Float;
  var calcHeight: Float;
  var calcSizeHeight: Float;
  var constraintWidth: Float;
  var realMaxWidth: Float;
  var sdfShader: h3d.shader.SignedDistanceField;
  var colorSegments: hl.types.ArrayBytes_Int;

  static function __constructor__(font: h2d.Text, parent: h2d.Font, _: h2d.Object) {
    this.colorSegments = null;
    this.realMaxWidth = -1;
    this.constraintWidth = -1;
    this.trimTrailingSpaces = true;
    this.lineBreak = true;
    this.lineSpacing = 0;
    this.letterSpacing = 0;
    // __constructor__@3463
    __constructor__(this, parent);
    // resolveFont@8375
    // set_textAlign@8377
    this.currentText = "";
  }

  static function resolveSubFont(fnt: h2d.Font, text: h2d.Text): h2d.Font {
    if (fnt.subFonts.length <= 0) {
    }
    return fnt.subFonts.array[0];
  }

  function resolveFont(_: h2d.Font): h2d.Font {
    while (true) {
      if (font != null) {
      }
      if (font.type != [unknown enum variant]) {
        return font;
      }
      var sub = h2d.$Text.resolveSubFont(font, this);
      if (font == sub) {
        // thrown@23
        throw thrown("Recursive font")
      }
      font = sub;
    }
    return null;
  }

  function set_font(_: h2d.Font): h2d.Font {
    // resolveFont@8375
    font = this.resolveFont(font);
    if (this.font == font) {
      return font;
    }
    this.font = font;
    if (font != null) {
      switch (font.type.constructorIndex) {
        case 0:
          if (this.sdfShader != null) {
            // removeShader@3337
            this.sdfShader = null;
          }
        case 1:
          var channel = font.type.0;
          var alphaCutoff = font.type.1;
          var smoothing = font.type.2;
          if (this.sdfShader == null) {
            this.sdfShader = new h3d.shader.SignedDistanceField@1116();
            // addShader@3336
          }
          if (this.smooth == null) {
            this.smooth = true;
          }
          this.sdfShader.alphaCutoff__ = alphaCutoff;
          this.sdfShader.smoothing__ = smoothing;
          this.sdfShader.constModified = true;
          this.sdfShader.channel__ = channel;
          this.sdfShader.constModified = true;
          if (smoothing == -1) {
          }
          this.sdfShader.autoSmoothing__ = false;
        case 2:
          // thrown@23
          throw thrown("assert")
      }
    }
    if (this.glyphs != null) {
      if (this.glyphs != null) {
        if (this.glyphs.parent != null) {
          this.glyphs.parent.visible(this.glyphs);
        }
      }
    }
    if (font == null) {
    }
    this.glyphs = new h2d.TileGroup@1087(font.tile, this);
    // set_visible@3102
    // rebuild@8388
    this.rebuild();
    return font;
  }

  function set_textAlign(_: other): other {
    if (this.textAlign == a) {
      return a;
    }
    this.textAlign = a;
    // rebuild@8388
    this.rebuild();
    return a;
  }

  function set_letterSpacing(_: Float): Float {
    if (this.letterSpacing == s) {
      return s;
    }
    this.letterSpacing = s;
    // rebuild@8388
    this.rebuild();
    return s;
  }

  function set_lineSpacing(_: Float): Float {
    if (this.lineSpacing == s) {
      return s;
    }
    this.lineSpacing = s;
    // rebuild@8388
    this.rebuild();
    return s;
  }

  function set_lineBreak(_: Bool): Bool {
    if (this.lineBreak == b) {
      return b;
    }
    this.lineBreak = b;
    // rebuild@8388
    this.rebuild();
    return b;
  }

  function constraintSize(height: Float, _: Float) {
    this.constraintWidth = width;
    // updateConstraint@8398
    this.updateConstraint();
  }

  function onAdd() {
    // onAdd@3107
    this.onAdd();
    // rebuild@8388
    this.rebuild();
  }

  function checkText() {
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (this.needsRebuild) {
      this.initGlyphs(this.currentText, null);
    }
  }

  function draw(_: h2d.RenderContext) {
    if (this.glyphs == null) {
      // fromColor@8485
      // emitTile@3338
      this.emitTile(ctx, fromColor(16711935, 16, 16, null));
      return;
    }
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (this.needsRebuild) {
      this.initGlyphs(this.currentText, null);
    }
    if (this.dropShadow != null) {
      var oldX = this.absX;
      var oldY = this.absY;
      this.absX = this.absX + this.dropShadow.dx * this.matA + this.dropShadow.dy * this.matC;
      this.absY = this.absY + this.dropShadow.dx * this.matB + this.dropShadow.dy * this.matD;
      var oldR = this.color.x;
      var oldG = this.color.y;
      var oldB = this.color.z;
      var oldA = this.color.w;
      this.color.x = this.dropShadow.color >> 16 && 255 / 255;
      this.color.y = this.dropShadow.color >> 8 && 255 / 255;
      this.color.z = this.dropShadow.color && 255 / 255;
      this.color.w = this.dropShadow.color >> 24 / 255;
      this.color.w = this.dropShadow.alpha * oldA;
      // drawWith@8542
      this.glyphs.drawWith(ctx, this);
      this.absX = oldX;
      this.absY = oldY;
      this.color.x = oldR;
      this.color.y = oldG;
      this.color.z = oldB;
      this.color.w = oldA;
    }
    // drawWith@8542
    this.glyphs.drawWith(ctx, this);
  }

  function set_text(_: <none>): <none> {
    t = if (t == null) {
      "null";
    } else {
      t;
    };
    if (t == this.text) {
      return t;
    }
    this.text = t;
    this.textChanged = true;
    this.validateText();
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
    return t;
  }

  function validateText() {}

  function rebuild() {
    this.calcDone = false;
    this.needsRebuild = true;
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
  }

  function calcTextWidth(_: <none>): Float {
    if (this.calcDone) {
      var ow = this.calcWidth;
      var oh = this.calcHeight;
      var osh = this.calcSizeHeight;
      var ox = this.calcXMin;
      var oy = this.calcYMin;
      this.initGlyphs(text, false);
      var w = this.calcWidth;
      this.calcWidth = ow;
      this.calcHeight = oh;
      this.calcSizeHeight = osh;
      this.calcXMin = ox;
      this.calcYMin = oy;
      return w;
    }
    this.initGlyphs(text, false);
    this.calcDone = false;
    return this.calcWidth;
  }

  function splitText(_: <none>): <none> {
    return this.splitRawText(text, 0, 0, null, null, null);
  }

  function splitRawText(leftMargin: <none>, afterData: other, font: other, sizes: h2d.Font, prevChar: hl.types.ArrayBytes_Float, _: other): <none> {
    leftMargin = if (leftMargin == null) {
      0;
    } else {
      leftMargin;
    };
    afterData = if (afterData == null) {
      0;
    } else {
      afterData;
    };
    if (prevChar == null) {
    }
    prevChar = if (-1 != null) {
      -1;
    } else {
      -1;
    };
    var maxWidth = this.realMaxWidth;
    if (sizes == null) {
      return text;
    }
    maxWidth = $Math.POSITIVE_INFINITY;
    maxWidth = maxWidth - afterData;
    if (font == null) {
      font = this.font;
    }
    // alloc_array@333
    // <none>@334
    var lines = <none>(alloc_array([missing expr], 0));
    var x = leftMargin;
    var lastPos = 0;
    var lastBreak = -1;
    var lastBreakX = 0;
    var i = -1;
    var maxLen = text.length;
    while (maxLen > i) {
      i++;
      if (i << 1 == 10) {
        // substr@8
        // push@64
        lastPos = i;
        if (sizes != null) {
          // push@166
        }
        x = 0;
        prevChar = -1;
        lastBreak = -1;
        leftMargin = 0;
        lastPos++;
        continue;
      }
      var startX = x;
      if (lastPos > lastPos) {
        x = startX + this.letterSpacing;
      }
      // get@2580
      var e = font.glyphs.get(i << 1);
      if (e == null) {
        // resolveChar@8493
        e = font.charset.resolveChar(i << 1, font.glyphs);
        if (e == null) {
          if (i << 1 != 13) {
          }
          if (i << 1 == 10) {
          }
          e = font.defaultChar;
        }
      }
      // getKerningOffset@8453
      var esize = e.width + e.getKerningOffset(prevChar);
      x = x + esize;
      prevChar = i << 1;
      if (this.lineBreak) {
        if (0 <= lastBreak) {
          if (this.trimTrailingSpaces) {
            // isSpace@8495
            if (font.charset.isSpace(prevChar)) {
            }
          }
          i = lastBreak;
          // substr@8
          // push@64
          lastPos = i + 1;
          if (sizes != null) {
            // push@166
          }
          x = 0;
          prevChar = -1;
          lastBreak = -1;
          leftMargin = 0;
        }
        // isBreakChar@8496
        if (font.charset.isBreakChar(prevChar)) {
          if (i + 1 != maxLen) {
            // isComplementChar@8497
          }
        }
        if (false) {
          // push@64
          if (sizes != null) {
            // push@166
          }
          x = x - leftMargin;
          if (this.trimTrailingSpaces) {
            // isSpace@8495
          }
          if (!font.charset.isSpace(prevChar)) {
            lastBreak = i - 1;
            lastBreakX = startX;
          }
          lastBreak = i;
          lastBreakX = x;
        }
      }
    }
    lastPos = text.length;
    // substr@8
    // push@64
    if (sizes != null) {
      // push@166
    }
    x = 0;
    prevChar = -1;
    lastBreak = -1;
    leftMargin = 0;
    // join@61
    return lines.join("
");
  }

  function getTextProgress(progress: <none>, _: Float): <none> {
    return text;
    // substr@8
    return text.substr(0, progress);
  }

  function initGlyphs(rebuild: <none>, _: other) {
    rebuild = if (rebuild == null) {
      true;
    } else {
      rebuild;
    };
    if (rebuild) {
      // clear@8531
      this.glyphs.clear();
    }
    var x = 0;
    var y = 0;
    var xMax = 0;
    var xMin = 0;
    var yMin = 0;
    var yMax = 0;
    var prevChar = -1;
    var linei = 0;
    var align = this.textAlign;
    var lines = new hl.types.ArrayBytes_Float@36();
    var dl = this.font.lineHeight + this.lineSpacing;
    var t = this.splitRawText(text, 0, 0, null, lines, null);
    while (lines.length > 0) {
      if (lines.length <= 0) {
        var lw = 0;
      }
      lw = lines.bytes[0 << 3];
      0++;
      x = lw;
    }
    this.calcWidth = x;
    switch (align.constructorIndex) {
      case 0:
        x = 0;
      case 1:
        if (align != [unknown enum variant]) {
        }
        var max = if (align == [unknown enum variant]) {
          // math_ceil@621
          math_ceil(this.calcWidth);
        } else {
          max = 0;
          // math_ceil@621
          math_ceil(this.realMaxWidth);
        };
        if (align != [unknown enum variant]) {
        }
        var k = if (align == [unknown enum variant]) {
          0.5;
        } else {
          1;
        };
        while (lines.length > 0) {
          var i = 0;
          i++;
          if (lines.length <= i) {
          }
          // math_ffloor@625
          if (lines.length <= i) {
            // __expand@196
            lines.__expand(i);
          }
          lines.bytes[i << 3] = math_ffloor(max - lines.bytes[i << 3] * k);
        }
        if (lines.length <= 0) {
        }
        x = lines.bytes[0 << 3];
        xMin = x;
    }
    var colors = this.colorSegments;
    var colorsPos = 0;
    if (colors != null) {
      if (colors.length == 0) {
        colors = null;
      }
    }
    if (rebuild) {
      // setDefaultColor@8535
      this.glyphs.setDefaultColor(16777215, null);
    }
    while (t.length > 0) {
      i = 0;
      i++;
      // get@2580
      var e = this.font.glyphs.get(i << 1);
      if (e == null) {
        // resolveChar@8493
        e = this.font.charset.resolveChar(i << 1, this.font.glyphs);
        if (e == null) {
          if (i << 1 != 13) {
          }
          if (i << 1 == 10) {
          }
          e = this.font.defaultChar;
        }
      }
      // getKerningOffset@8453
      var offs = e.getKerningOffset(prevChar);
      var esize = e.width + offs;
      if (rebuild) {
        if (colors != null) {
          if (colors.length <= colorsPos) {
          }
          if (colors.bytes[colorsPos << 2] == i) {
            if (colors.length <= colorsPos + 1) {
              var c = 0;
            }
            c = colors.bytes[c << 2];
            // setDefaultColor@8535
            this.glyphs.setDefaultColor(c, c >> 24 / 255);
            colorsPos = colorsPos + 2;
            if (colors.length <= colorsPos) {
              colors = null;
            }
          }
        }
      }
      if (i << 1 == 10) {
        xMax = x;
        switch (align.constructorIndex) {
          case 0:
            x = 0;
          case 1:
            linei++;
            if (lines.length <= linei) {
            }
            x = lines.bytes[linei << 3];
            xMin = x;
        }
        y = y + dl;
        prevChar = -1;
      }
      if (e != null) {
        if (rebuild) {
          this.glyphs.content.<field14>(x + offs, y, this.glyphs.curColor.x, this.glyphs.curColor.y, this.glyphs.curColor.z, this.glyphs.curColor.w, e.t);
        }
        if (y == 0) {
          yMin = e.t.dy;
        }
        var ty = y + e.t.dy + e.t.height;
        yMax = ty;
        x = x + esize + this.letterSpacing;
      }
      prevChar = i << 1;
    }
    xMax = x;
    this.calcXMin = xMin;
    this.calcYMin = yMin;
    this.calcWidth = xMax - xMin;
    this.calcHeight = yMax - yMin;
    this.calcSizeHeight = y + this.font.lineHeight;
    this.calcDone = true;
    if (rebuild) {
      this.needsRebuild = false;
    }
  }

  function updateSize() {
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (!this.calcDone) {
      this.initGlyphs(this.text, this.needsRebuild);
    }
  }

  function get_textHeight(): Float {
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (!this.calcDone) {
      this.initGlyphs(this.text, this.needsRebuild);
    }
    if (this.font.baseLine == 0) {
      return this.calcSizeHeight;
    }
    return this.calcSizeHeight - this.font.baseLine + this.font.lineHeight;
  }

  function get_textWidth(): Float {
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (!this.calcDone) {
      this.initGlyphs(this.text, this.needsRebuild);
    }
    return this.calcWidth;
  }

  function set_maxWidth(_: other): other {
    if (this.maxWidth == w) {
      return w;
    }
    this.maxWidth = w;
    // updateConstraint@8398
    this.updateConstraint();
    return w;
  }

  function updateConstraint() {
    var old = this.realMaxWidth;
    if (this.maxWidth == null) {
      this.realMaxWidth = this.constraintWidth;
    } else {
      this.realMaxWidth = this.maxWidth;
      this.realMaxWidth = this.maxWidth;
    }
    if (this.realMaxWidth != old) {
      // rebuild@8388
      this.rebuild();
    }
  }

  function set_textColor(_: Int): Int {
    if (this.textColor == c) {
      return c;
    }
    this.textColor = c;
    var a = this.color.w;
    this.color.x = c >> 16 && 255 / 255;
    this.color.y = c >> 8 && 255 / 255;
    this.color.z = c && 255 / 255;
    this.color.w = c >> 24 / 255;
    this.color.w = a;
    return c;
  }

  function setColorSegments(_: hl.types.ArrayBytes_Int) {
    this.colorSegments = arr;
    this.needsRebuild = true;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.textChanged) {
      if (this.text != this.currentText) {
        this.textChanged = false;
        this.currentText = this.text;
        this.calcDone = false;
        this.needsRebuild = true;
      }
    }
    if (!this.calcDone) {
      this.initGlyphs(this.text, this.needsRebuild);
    }
    var h = if (forSize) {
      var x = this.calcXMin;
      var y = 0;
      var w = this.calcWidth;
      this.calcSizeHeight;
    } else {
      x = this.calcXMin;
      y = this.calcYMin;
      w = this.calcWidth;
      this.calcHeight;
    };
    // addBounds@3097
    addBounds(this, relativeTo, out, x, y, w, h);
  }
}

class h2d.$Text extends hl.Class {

  dynamic function __constructor__(parent: h2d.Font, _: h2d.Object) {
    this.colorSegments = null;
    this.realMaxWidth = -1;
    this.constraintWidth = -1;
    this.trimTrailingSpaces = true;
    this.lineBreak = true;
    this.lineSpacing = 0;
    this.letterSpacing = 0;
    // __constructor__@3463
    __constructor__(this, parent);
    // resolveFont@8375
    // set_textAlign@8377
    this.currentText = "";
  }

  dynamic function resolveSubFont(text: h2d.Text): h2d.Font {
    if (fnt.subFonts.length <= 0) {
    }
    return fnt.subFonts.array[0];
  }
}

