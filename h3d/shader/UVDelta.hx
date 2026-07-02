// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$UVDelta extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(dy: other, sx: other, sy: other, _: other) {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    sx = if (sx == null) {
      1;
    } else {
      sx;
    };
    sy = if (sy == null) {
      1;
    } else {
      sy;
    };
    this.uvScale__ = new h3d.VectorImpl@664(0, 0, 0);
    this.uvDelta__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
    this.uvDelta__.x = dx;
    this.uvDelta__.y = dy;
    this.uvDelta__.z = 0;
    this.uvScale__.x = sx;
    this.uvScale__.y = sy;
    this.uvScale__.z = 0;
  }
}

