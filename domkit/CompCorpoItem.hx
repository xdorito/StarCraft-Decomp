// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoItem;

  static function __constructor__(_: domkit.CompCorpoItem) {
    // closure : <none>@21121
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CorpoItem@13415(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@21122
    }
    // __constructor__@3837
    __constructor__(this, "corpo-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CorpoItem@13415(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.elt.$CorpoItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

