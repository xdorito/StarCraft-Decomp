// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSceneInspectorObject3dComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSceneInspectorObject3dComp;

  static function __constructor__(_: domkit.CompSceneInspectorObject3dComp) {
    // closure : <none>@26714
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject3dComp@2368(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26715
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object3d-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject3dComp@2368(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSceneInspectorObjectComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObject3dComp;
    this.parser = domkit.$CompSceneInspectorObjectComp.inst.parser;
  }
}

