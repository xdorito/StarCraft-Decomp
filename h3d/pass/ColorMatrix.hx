// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.ColorMatrix extends h3d.pass.ScreenFx {

  static function __constructor__(m: h3d.pass.ColorMatrix, _: h3d.MatrixImpl) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass.ColorMatrixShader@11297(), null);
    if (m != null) {
      this.shader.matrix__ = m;
    } else {
      // identity@4147
      this.shader.matrix__.identity();
    }
    this.shader.maskPower__ = 1;
    this.shader.maskChannel__.x = 1;
    this.shader.maskChannel__.y = 0;
    this.shader.maskChannel__.z = 0;
    this.shader.maskChannel__.w = 0;
  }

  function get_matrix(): h3d.MatrixImpl {
    return this.shader.matrix__;
  }

  function set_matrix(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.shader.matrix__ = m;
    return m;
  }

  function get_maskPower(): Float {
    return this.shader.maskPower__;
  }

  function set_maskPower(_: Float): Float {
    this.shader.maskPower__ = p;
    return p;
  }

  function apply(out: h3d.mat.Texture, mask: h3d.mat.Texture, maskMatrix: h3d.mat.Texture, _: h2d.col.Matrix) {
    // get_engine@6559
    // pushTarget@2552
    pushTarget(this.get_engine(), out, null, null, null);
    this.shader.texture__ = src;
    this.shader.constModified = true;
    if (mask != null) {
    }
    this.shader.useMask__ = false;
    if (mask != null) {
      this.shader.mask__ = mask;
      if (maskMatrix == null) {
        this.shader.maskMatA__.x = 1;
        this.shader.maskMatA__.y = 0;
        this.shader.maskMatA__.z = 0;
        this.shader.maskMatB__.x = 0;
        this.shader.maskMatB__.y = 1;
        this.shader.maskMatB__.z = 0;
      } else {
        this.shader.maskMatA__.x = maskMatrix.a;
        this.shader.maskMatA__.y = maskMatrix.c;
        this.shader.maskMatA__.z = maskMatrix.x;
        this.shader.maskMatB__.x = maskMatrix.b;
        this.shader.maskMatB__.y = maskMatrix.d;
        this.shader.maskMatB__.z = maskMatrix.y;
      }
    }
    // render@6564
    this.render();
    // get_engine@6559
    // popTarget@2556
    this.get_engine().popTarget();
  }
}

class h3d.pass.$ColorMatrix extends hl.Class {

  dynamic function __constructor__(_: h3d.MatrixImpl) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass.ColorMatrixShader@11297(), null);
    if (m != null) {
      this.shader.matrix__ = m;
    } else {
      // identity@4147
      this.shader.matrix__.identity();
    }
    this.shader.maskPower__ = 1;
    this.shader.maskChannel__.x = 1;
    this.shader.maskChannel__.y = 0;
    this.shader.maskChannel__.z = 0;
    this.shader.maskChannel__.w = 0;
  }
}

class h3d.pass.$ColorMatrixShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.maskChannel__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.maskPower__ = 0;
    this.maskMatB__ = new h3d.VectorImpl@664(0, 0, 0);
    this.maskMatA__ = new h3d.VectorImpl@664(0, 0, 0);
    this.matrix2__ = new h3d.MatrixImpl@649();
    this.hasSecondMatrix__ = false;
    this.maskInvert__ = false;
    this.useMask__ = false;
    this.useAlpha__ = false;
    this.matrix__ = new h3d.MatrixImpl@649();
  }
}

