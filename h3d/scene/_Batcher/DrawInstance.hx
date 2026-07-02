// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene._Batcher.DrawInstance {
  var shaderData: h3d.scene._Batcher.ShaderData;
  var passID: Int;

  static function __constructor__(shaderData: h3d.scene._Batcher.DrawInstance, passID: h3d.scene._Batcher.ShaderData, _: Int) {
    this.shaderData = shaderData;
    this.passID = passID;
  }
}

