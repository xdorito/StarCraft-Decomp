// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$TextureHandle extends hl.Class {

  dynamic function __constructor__(handle: h3d.mat.Texture, _: other) {
    this.texture = t;
    this.handle = handle;
  }
}

class h3d.mat.TextureHandle {
  var texture: h3d.mat.Texture;
  var handle: other;

  static function __constructor__(t: h3d.mat.TextureHandle, handle: h3d.mat.Texture, _: other) {
    this.texture = t;
    this.handle = handle;
  }
}

