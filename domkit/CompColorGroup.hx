// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColorGroup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColorGroup;

  static function __constructor__(_: domkit.CompColorGroup) {
    // closure : <none>@20172
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorGroup@12599(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20173
    }
    // __constructor__@3837
    __constructor__(this, "color-group", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorGroup@12599(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ColorGroup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

