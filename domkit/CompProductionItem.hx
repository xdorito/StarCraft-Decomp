// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProductionItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProductionItem;

  static function __constructor__(_: domkit.CompProductionItem) {
    // closure : <none>@26078
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionItem@17842(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@26079
    }
    // __constructor__@3837
    __constructor__(this, "production-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionItem@17842(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.b.$ProductionItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

