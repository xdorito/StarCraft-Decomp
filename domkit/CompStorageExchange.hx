// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStorageExchange extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStorageExchange;

  static function __constructor__(_: domkit.CompStorageExchange) {
    // closure : <none>@27390
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.StorageExchange@12218(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27391
    }
    // __constructor__@3837
    __constructor__(this, "storage-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.StorageExchange@12218(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.$StorageExchange;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

