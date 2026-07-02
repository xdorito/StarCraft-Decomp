// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$PassObject extends hl.Class {

  dynamic function __constructor__() {
    this.texture = 0;
  }
}

class h3d.pass.PassObject {
  var next: h3d.pass.PassObject;
  var nextAlloc: h3d.pass.PassObject;
  var pass: h3d.mat.Pass;
  var obj: h3d.scene.Object;
  var index: Int;
  var shaders: hxsl.ShaderList;
  var shader: hxsl.RuntimeShader;
  var depth: Float;
  var texture: Int;

  static function __constructor__(_: h3d.pass.PassObject) {
    this.texture = 0;
  }
}

