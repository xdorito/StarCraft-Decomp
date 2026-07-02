// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Drawable extends h2d.Object {
  var color: h3d.Vector4Impl;
  var smooth: other;
  var tileWrap: Bool;
  var colorKey: other;
  var shaders: hxsl.ShaderList;

  static function __constructor__(parent: h2d.Drawable, _: h2d.Object) {
    // __constructor__@3146
    __constructor__(this, parent);
    this.color = new h3d.Vector4Impl@323(1, 1, 1, 1);
  }

  function set_tileWrap(_: Bool): Bool {
    this.tileWrap = b;
    return b;
  }

  function get_colorAdd(): h3d.VectorImpl {
    var s = this.getShader(h3d.shader.$ColorAdd);
    if (s == null) {
      return null;
    }
    return s.color__;
  }

  function set_colorAdd(_: h3d.VectorImpl): h3d.VectorImpl {
    var s = this.getShader(h3d.shader.$ColorAdd);
    if (s == null) {
      if (c != null) {
        // addShader@3336
        s = this.addShader(new h3d.shader.ColorAdd@12155(null));
        s.color__ = c;
      }
    } else {
      if (c == null) {
        // removeShader@3337
      } else {
        s.color__ = c;
      }
    }
    return c;
  }

  function drawFiltered(tile: h2d.RenderContext, _: h2d.Tile) {
    var old = this.shaders;
    this.shaders = null;
    // drawFiltered@3124
    this.drawFiltered(ctx, tile);
    this.shaders = old;
  }

  function set_colorKey(_: other): other {
    var s = this.getShader(h3d.shader.$ColorKey);
    if (s == null) {
      if (v != null) {
        // addShader@3336
        s = this.addShader(new h3d.shader.ColorKey@12159(-16777216 || v));
      }
    } else {
      if (v == null) {
        // removeShader@3337
      } else {
        s.colorKey__.x = -16777216 || v >> 16 && 255 / 255;
        s.colorKey__.y = -16777216 || v >> 8 && 255 / 255;
        s.colorKey__.z = -16777216 || v && 255 / 255;
        s.colorKey__.w = -16777216 || v >> 24 / 255;
      }
    }
    this.colorKey = v;
    return v;
  }

  function adjustColor(_: other) {
    if (col == null) {
      // set_colorMatrix@3333
    } else {
      // get_colorMatrix@3332
      var m = this.get_colorMatrix();
      if (m == null) {
        m = new h3d.MatrixImpl@649();
        // set_colorMatrix@3333
      }
      // identity@4147
      m.identity();
      // adjustColor@4197
      m.adjustColor(col);
    }
  }

  function get_colorMatrix(): h3d.MatrixImpl {
    var s = this.getShader(h3d.shader.$ColorMatrix);
    if (s == null) {
      return null;
    }
    return s.matrix__;
  }

  function set_colorMatrix(_: h3d.MatrixImpl): h3d.MatrixImpl {
    var s = this.getShader(h3d.shader.$ColorMatrix);
    if (s == null) {
      if (m != null) {
        // addShader@3336
        s = this.addShader(new h3d.shader.ColorMatrix@1120(null));
        s.matrix__ = m;
      }
    } else {
      if (m == null) {
        // removeShader@3337
      } else {
        s.matrix__ = m;
      }
    }
    return m;
  }

  function getShader(_: hl.Class): hxsl.Shader {
    if (this.shaders != null) {
      while (this.shaders != null) {
        var s = this.shaders.s;
        // check@14
        if (stype.check(s)) {
          s = s;
        }
        s = null;
        if (s != null) {
          return s;
        }
      }
    }
    return null;
  }

  function getShaders(): hxsl._ShaderList.ShaderIterator {
    return new hxsl._ShaderList.ShaderIterator@12164(this.shaders, null);
  }

  function addShader(_: hxsl.Shader): hxsl.Shader {
    if (s == null) {
      // thrown@23
      throw thrown("Can't add null shader")
    }
    // addSort@3460
    this.shaders = addSort(s, this.shaders);
    return s;
  }

  function removeShader(_: hxsl.Shader): Bool {
    var prev = null;
    var cur = this.shaders;
    while (cur != null) {
      if (cur.s == s) {
        if (prev == null) {
          this.shaders = cur.next;
        }
        prev.next = cur.next;
        return true;
      }
      prev = cur;
      cur = prev.next;
    }
    return false;
  }

  function emitTile(tile: h2d.RenderContext, _: h2d.Tile) {
    if (tile == null) {
      tile = new h2d.Tile@1085(null, 0, 0, 5, 5, null, null);
    }
    if (![missing expr]) {
      return;
    }
  }
}

class h2d.$Drawable extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@3146
    __constructor__(this, parent);
    this.color = new h3d.Vector4Impl@323(1, 1, 1, 1);
  }
}

