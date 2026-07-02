// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemDetail extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemDetail;

  static function __constructor__(_: domkit.CompItemDetail) {
    // closure : <none>@24345
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemDetail@16034(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@24346
    }
    // __constructor__@3837
    __constructor__(this, "item-detail", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemDetail@16034(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ItemDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

