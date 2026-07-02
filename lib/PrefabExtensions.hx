// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.PrefabExtensions {

  static function toFx(obj: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
    // closure : <none>@37130
    // find@3897
    return obj.find((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(o)) {
      }
      return null;
    });
  }
}

