// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab._Prefab.ContextMake_Impl_ {

  static function fromObject3D(parent: h3d.scene.Object): hrt.prefab.ContextShared {
    return new hrt.prefab.ContextShared@775(null, null, parent, true);
  }

  static function fromObject2D(parent: h2d.Object): hrt.prefab.ContextShared {
    return new hrt.prefab.ContextShared@775(null, parent, null, true);
  }
}

