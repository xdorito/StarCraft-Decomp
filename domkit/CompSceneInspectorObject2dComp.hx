// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSceneInspectorObject2dComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSceneInspectorObject2dComp;

  static function __constructor__(_: domkit.CompSceneInspectorObject2dComp) {
    // closure : <none>@26711
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject2dComp@2369(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26712
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object2d-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject2dComp@2369(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSceneInspectorObjectComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObject2dComp;
    this.parser = domkit.$CompSceneInspectorObjectComp.inst.parser;
  }
}

