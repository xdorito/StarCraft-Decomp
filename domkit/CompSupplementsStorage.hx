// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSupplementsStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSupplementsStorage;

  static function __constructor__(_: domkit.CompSupplementsStorage) {
    // closure : <none>@27397
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SupplementsStorage@15020(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27398
    }
    // __constructor__@3837
    __constructor__(this, "supplements-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SupplementsStorage@15020(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$SupplementsStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

