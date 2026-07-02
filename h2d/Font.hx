// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Font {
  var name: <none>;
  var size: Int;
  var baseLine: Float;
  var lineHeight: Float;
  var tile: h2d.Tile;
  var tilePath: <none>;
  var type: other;
  var charset: hxd.Charset;
  var subFonts: hl.types.ArrayObj;
  var glyphs: haxe.ds.IntMap;
  var nullChar: h2d.FontChar;
  var defaultChar: h2d.FontChar;
  var initSize: Int;
  var offsetX: Float;
  var offsetY: Float;

  static function __constructor__(name: h2d.Font, size: <none>, type: Int, _: other) {
    this.offsetY = 0;
    this.offsetX = 0;
    this.name = name;
    this.size = size;
    this.initSize = size;
    this.glyphs = new haxe.ds.IntMap@344();
    this.nullChar = [missing expr];
    this.defaultChar = [missing expr];
    this.charset = getDefault();
    if (name != null) {
      this.tilePath = [missing expr];
    }
    if (type == null) {
      this.type = [unknown enum variant];
    } else {
      this.type = type;
    }
  }

  function getChar(_: Int): h2d.FontChar {
    // get@2580
    var c = this.glyphs.get(code);
    if (c == null) {
      // resolveChar@8493
      c = this.charset.resolveChar(code, this.glyphs);
      if (c == null) {
        if (code != 13) {
        }
        if (code == 10) {
        }
        c = this.defaultChar;
      }
    }
    return c;
  }

  function setOffset(y: Float, _: Float) {
    var dx = x - this.offsetX;
    var dy = y - this.offsetY;
    if (dx == 0) {
      if (dy == 0) {
        return;
      }
    }
    // iterator@2584
    var g = this.glyphs.iterator();
    while (g.hasNext()) {
      g = g.next();
      g.t.dx = g.t.dx + dx;
      g.t.dy = g.t.dy + dy;
    }
    this.offsetX = this.offsetX + dx;
    this.offsetY = this.offsetY + dy;
  }

  function clone(): h2d.Font {
    var f = new h2d.Font@1109(this.name, this.size, null);
    f.baseLine = this.baseLine;
    f.lineHeight = this.lineHeight;
    // clone@8474
    f.tile = this.tile.clone();
    f.charset = this.charset;
    // clone@8454
    f.defaultChar = this.defaultChar.clone();
    f.type = this.type;
    f.offsetX = this.offsetX;
    f.offsetY = this.offsetY;
    // keys@2583
    var g = this.glyphs.keys();
    while (g.hasNext()) {
      g = g.next();
      // get@2580
      var c = this.glyphs.get(g);
      // clone@8454
      var c2 = c.clone();
      if (c == this.defaultChar) {
        f.defaultChar = c2;
      }
      // set@2579
      f.glyphs.set(g, c2);
    }
    return f;
  }

  function resizeTo(_: Int) {
    var ratio = size / this.size;
    // iterator@2584
    var c = this.glyphs.iterator();
    while (c.hasNext()) {
      c = c.next();
      c.width = c.width * ratio;
      // scaleToSize@8471
      c.t.scaleToSize(c.t.width * ratio, c.t.height * ratio);
      c.t.dx = c.t.dx * ratio;
      c.t.dy = c.t.dy * ratio;
      var k = c.kerning;
      while (k != null) {
        k.offset = k.offset * ratio;
        k = k.next;
      }
    }
    // math_ceil@621
    this.lineHeight = math_ceil(this.lineHeight * ratio);
    // math_ceil@621
    this.baseLine = math_ceil(this.baseLine * ratio);
    this.size = size;
  }

  function hasChar(_: Int): Bool {
    // get@2580
    if (this.glyphs.get(code) != null) {
    }
    return false;
  }

  function dispose() {
    // dispose@8473
    this.tile.dispose();
  }

  function calcBaseLine(): Float {
    var padding = 0;
    // get@2580
    var space = this.glyphs.get(32);
    if (space != null) {
      padding = space.t.height * 0.5;
    }
    // get@2580
    var a = this.glyphs.get(65);
    if (a == null) {
      // get@2580
      a = this.glyphs.get(97);
    }
    if (a == null) {
      // get@2580
      a = this.glyphs.get(48);
    }
    if (a == null) {
      return this.lineHeight - 2 - padding;
    }
    return a.t.dy + a.t.height - padding;
  }
}

class h2d.FontChar {
  var t: h2d.Tile;
  var width: Float;
  var kerning: h2d.Kerning;

  static function __constructor__(t: h2d.FontChar, w: h2d.Tile, _: Float) {
    this.t = t;
    this.width = w;
  }

  function addKerning(offset: Int, _: Int) {
    var k = new h2d.Kerning@1113(prevChar, offset);
    k.next = this.kerning;
    this.kerning = k;
  }

  function getKerningOffset(_: Int): Float {
    var k = this.kerning;
    while (k != null) {
      if (k.prevChar == prevChar) {
        return k.offset;
      }
      k = k.next;
    }
    return 0;
  }

  function clone(): h2d.FontChar {
    var c = new h2d.FontChar@1112(this.t, this.width);
    var k = this.kerning;
    if (k != null) {
      var kc = new h2d.Kerning@1113(k.prevChar, k.offset);
      c.kerning = kc;
      k = k.next;
      while (k != null) {
        var kn = new h2d.Kerning@1113(k.prevChar, k.offset);
        kc.next = kn;
        kc = kn;
        k = k.next;
      }
    }
    return c;
  }
}

class h2d.$Kerning extends hl.Class {

  dynamic function __constructor__(o: Int, _: Float) {
    this.prevChar = c;
    this.offset = o;
  }
}

class h2d.$FontChar extends hl.Class {

  dynamic function __constructor__(w: h2d.Tile, _: Float) {
    this.t = t;
    this.width = w;
  }
}

class h2d.$FontType extends hl.Enum {
  var BitmapFont: other;
  var FontGroup: other;

  dynamic function SignedDistanceField(_: Float, _: Float): other {
    return SignedDistanceField(reg0, reg1, reg2);
  }
}

class h2d.$Font extends hl.Class {

  dynamic function __constructor__(size: <none>, type: Int, _: other) {
    this.offsetY = 0;
    this.offsetX = 0;
    this.name = name;
    this.size = size;
    this.initSize = size;
    this.glyphs = new haxe.ds.IntMap@344();
    this.nullChar = [missing expr];
    this.defaultChar = [missing expr];
    this.charset = getDefault();
    if (name != null) {
      this.tilePath = [missing expr];
    }
    if (type == null) {
      this.type = [unknown enum variant];
    } else {
      this.type = type;
    }
  }
}

