// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSceneInspectorInfoComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSceneInspectorInfoComp;

  static function __constructor__(_: domkit.CompSceneInspectorInfoComp) {
    // closure : <none>@26706
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorInfoComp@2365(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@26707
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-info-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorInfoComp@2365(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$SceneInspectorInfoComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

