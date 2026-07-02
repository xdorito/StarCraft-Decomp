// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompModifiableItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompModifiableItem;

  static function __constructor__(_: domkit.CompModifiableItem) {
    // closure : <none>@19911
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ModifiableItem@12222(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19912
    }
    // __constructor__@3837
    __constructor__(this, "modifiable-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ModifiableItem@12222(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.$ModifiableItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

