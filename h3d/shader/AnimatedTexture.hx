// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$AnimatedTexture extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(frameDivisionX: h3d.mat.Texture, frameDivisionY: Int, totalFrames: Int, speed: other, _: other) {
    totalFrames = if (totalFrames == null) {
      -1;
    } else {
      totalFrames;
    };
    if (speed == null) {
    }
    this.loop__ = false;
    this.startTime__ = 0;
    this.totalFrames__ = 0;
    this.frameDivision__ = new h3d.VectorImpl@664(0, 0, 0);
    this.speed__ = 0;
    this.startFrame__ = 0;
    this.blendBetweenFrames__ = true;
    this.useSourceUVs__ = true;
    // __constructor__@3459
    __constructor__(this);
    this.texture__ = texture;
    if (0 > totalFrames) {
      totalFrames = frameDivisionX * frameDivisionY;
    }
    this.frameDivision__.x = frameDivisionX;
    this.frameDivision__.y = frameDivisionY;
    this.frameDivision__.z = 0;
    this.totalFrames__ = totalFrames;
    this.speed__ = 1;
    this.constModified = true;
    this.loop__ = true;
  }
}

