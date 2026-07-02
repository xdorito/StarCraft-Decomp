// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuyoutItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuyoutItem;

  static function __constructor__(_: domkit.CompBuyoutItem) {
    // closure : <none>@19913
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.BuyoutItem@12370(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19914
    }
    // __constructor__@3837
    __constructor__(this, "buyout-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.BuyoutItem@12370(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.elt.$BuyoutItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

