// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompIcon;

  static function __constructor__(_: domkit.CompIcon) {
    // closure : <none>@24287
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Icon@1164(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24288
    }
    // __constructor__@3837
    __constructor__(this, "icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Icon@1164(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Icon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

