// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGroupSelection extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGroupSelection;

  static function __constructor__(_: domkit.CompGroupSelection) {
    // closure : <none>@24259
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.GroupSelection@2919(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24260
    }
    // __constructor__@3837
    __constructor__(this, "group-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.GroupSelection@2919(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$GroupSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

