// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d._Engine.TargetTmp {
  var t: h3d.mat.Texture;
  var textures: hl.types.ArrayObj;
  var next: h3d._Engine.TargetTmp;
  var layer: Int;
  var mipLevel: Int;
  var depthBinding: other;

  static function __constructor__(t: h3d._Engine.TargetTmp, n: h3d.mat.Texture, l: h3d._Engine.TargetTmp, m: Int, db: Int, _: other) {
    this.t = t;
    this.next = n;
    this.layer = l;
    this.mipLevel = m;
    this.depthBinding = db;
  }
}

