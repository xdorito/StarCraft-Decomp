// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.ModelLibraryCache {
  var wasMade: Bool;
  var hmdPrim: h3d.prim.HMDModel;
  var shader: hrt.prefab.l3d.modellibrary.AtlasShader;
  var geomBounds: hl.types.ArrayObj;

  static function __constructor__(_: hrt.prefab.l3d.modellibrary.ModelLibraryCache) {
    this.wasMade = false;
  }
}

