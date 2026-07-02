// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSceneInspectorComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSceneInspectorComp;

  static function __constructor__(_: domkit.CompSceneInspectorComp) {
    // closure : <none>@26701
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorComp@2364(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26702
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorComp@2364(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$SceneInspectorComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

