// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat._BigTexture.QuadTree {
  var x: Int;
  var y: Int;
  var width: Int;
  var height: Int;
  var used: Bool;
  var texture: hxd.res.Image;
  var alphaChannel: hxd.res.Image;
  var tr: h3d.mat._BigTexture.QuadTree;
  var tl: h3d.mat._BigTexture.QuadTree;
  var br: h3d.mat._BigTexture.QuadTree;
  var bl: h3d.mat._BigTexture.QuadTree;
  var loadingColor: Bool;

  static function __constructor__(x: h3d.mat._BigTexture.QuadTree, y: Int, w: Int, h: Int, _: Int) {
    this.x = x;
    this.y = y;
    this.width = w;
    this.height = h;
  }
}

