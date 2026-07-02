// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompResourceIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompResourceIcon;

  static function __constructor__(_: domkit.CompResourceIcon) {
    // closure : <none>@26278
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ResourceIcon@2268(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26279
    }
    // __constructor__@3837
    __constructor__(this, "resource-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ResourceIcon@2268(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ResourceIcon;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

