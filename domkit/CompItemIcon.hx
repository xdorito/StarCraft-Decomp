// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemIcon;

  static function __constructor__(_: domkit.CompItemIcon) {
    // closure : <none>@24347
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemIcon@2231(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24348
    }
    // __constructor__@3837
    __constructor__(this, "item-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemIcon@2231(args.array(0), parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.comp.$ItemIcon;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

