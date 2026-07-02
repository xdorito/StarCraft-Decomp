// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDecalSelection extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDecalSelection;

  static function __constructor__(_: domkit.CompDecalSelection) {
    // closure : <none>@22363
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.DecalSelection@2920(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22364
    }
    // __constructor__@3837
    __constructor__(this, "decal-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.DecalSelection@2920(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$DecalSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

