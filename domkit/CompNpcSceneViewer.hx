// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompNpcSceneViewer extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompNpcSceneViewer;

  static function __constructor__(_: domkit.CompNpcSceneViewer) {
    // closure : <none>@25169
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.NpcSceneViewer@14017(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25170
    }
    // __constructor__@3837
    __constructor__(this, "npc-scene-viewer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.NpcSceneViewer@14017(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$NpcSceneViewer;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

