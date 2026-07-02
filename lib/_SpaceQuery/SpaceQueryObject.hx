// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._SpaceQuery.SpaceQueryObject {
  var ent: ent.Entity;
  var bounds: h3d.col.Bounds;
  var rotZ: Float;
  var ray: Float;

  static function __constructor__(ent: lib._SpaceQuery.SpaceQueryObject, bounds: ent.Entity, rotZ: h3d.col.Bounds, _: Float) {
    this.ent = ent;
    this.bounds = bounds;
    this.rotZ = rotZ;
    this.ray = -bounds.xMin;
  }
}

