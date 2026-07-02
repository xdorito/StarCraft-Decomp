// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.ShaderInstance {
  var id: Int;
  var shader: other;
  var params: haxe.ds.IntMap;
  static var UID: Int;

  static function __constructor__(shader: hxsl.ShaderInstance, _: other) {
    hxsl.$ShaderInstance.UID++;
    hxsl.$ShaderInstance.UID = hxsl.$ShaderInstance.UID;
    this.id = hxsl.$ShaderInstance.UID;
    this.shader = shader;
    this.params = new haxe.ds.IntMap@344();
  }
}

