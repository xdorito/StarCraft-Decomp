// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompWarehouseStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompWarehouseStorage;

  static function __constructor__(_: domkit.CompWarehouseStorage) {
    // closure : <none>@27597
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseStorage@18957(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27598
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseStorage@18957(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$WarehouseStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

