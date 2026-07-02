// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.fwd.$Light extends hl.Class {

  dynamic function __constructor__(parent: hxsl.Shader, _: h3d.scene.Object) {
    this.priority = 0;
    this.cullingDistance = -1;
    // __constructor__@4093
    __constructor__(this, shader, parent);
  }
}

class h3d.scene.fwd.Light extends h3d.scene.Light {
  var objectDistance: Float;
  var cullingDistance: Float;
  var priority: Int;

  static function __constructor__(shader: h3d.scene.fwd.Light, parent: hxsl.Shader, _: h3d.scene.Object) {
    this.priority = 0;
    this.cullingDistance = -1;
    // __constructor__@4093
    __constructor__(this, shader, parent);
  }

  function get_enableSpecular(): Bool {
    return false;
  }

  function set_enableSpecular(_: Bool): Bool {
    if (b) {
      // thrown@23
      throw thrown("Not implemented for this light")
    }
    return false;
  }
}

