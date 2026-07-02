// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$GPUAnchor extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.indirectShader = new gfx.IndirectTransformShader@10357();
    this.shader = new shaders.MatrixTransformShader@10356();
    // __constructor__@3962
    __constructor__(this, parent);
    this.shader.prevMatrix__ = new h3d.MatrixImpl@649();
    this.shader.matrix__ = new h3d.MatrixImpl@649();
  }
}

class gfx.$IndirectTransformShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.matrix__ = new h3d.MatrixImpl@649();
    // __constructor__@3459
    __constructor__(this);
  }
}

class gfx.GPUAnchor extends h3d.scene.Object {
  var shader: shaders.MatrixTransformShader;
  var indirectShader: gfx.IndirectTransformShader;

  static function __constructor__(parent: gfx.GPUAnchor, _: h3d.scene.Object) {
    this.indirectShader = new gfx.IndirectTransformShader@10357();
    this.shader = new shaders.MatrixTransformShader@10356();
    // __constructor__@3962
    __constructor__(this, parent);
    this.shader.prevMatrix__ = new h3d.MatrixImpl@649();
    this.shader.matrix__ = new h3d.MatrixImpl@649();
  }

  function systemToRelative(_: h3d.VectorImpl): h3d.VectorImpl {
    var transformedPos = new h3d.VectorImpl@664(pos.x, pos.y, pos.z);
    transformedPos.x = transformedPos.x - this.x;
    transformedPos.y = transformedPos.y - this.y;
    transformedPos.z = transformedPos.z - this.z;
    return transformedPos;
  }

  function worldToRelative(_: h3d.VectorImpl): h3d.VectorImpl {
    var transformedPos = new h3d.VectorImpl@664(pos.x, pos.y, pos.z);
    // getAbsPos@3919
    var pos.x = 0;
    var pos.y = 0;
    var pos.z = 0;
    pos.x = this.getAbsPos()._41;
    pos.y = this.getAbsPos()._42;
    pos.z = this.getAbsPos()._43;
    transformedPos.x = transformedPos.x - pos.x;
    transformedPos.y = transformedPos.y - pos.y;
    transformedPos.z = transformedPos.z - pos.z;
    return transformedPos;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // load@4183
    this.shader.prevMatrix__.load(this.shader.matrix__);
    // getAbsPos@3919
    // load@4183
    this.shader.matrix__.load(this.getAbsPos());
    this.indirectShader.matrix__ = this.shader.matrix__;
  }
}

