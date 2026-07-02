// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemInfo;

  static function __constructor__(_: domkit.CompItemInfo) {
    // closure : <none>@24352
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemInfo@14718(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24353
    }
    // __constructor__@3837
    __constructor__(this, "item-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemInfo@14718(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

