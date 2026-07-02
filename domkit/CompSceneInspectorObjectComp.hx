// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSceneInspectorObjectComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSceneInspectorObjectComp;

  static function __constructor__(_: domkit.CompSceneInspectorObjectComp) {
    // closure : <none>@26709
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObjectComp@2366(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26710
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObjectComp@2366(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObjectComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

