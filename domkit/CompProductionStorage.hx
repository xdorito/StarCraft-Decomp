// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProductionStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProductionStorage;

  static function __constructor__(_: domkit.CompProductionStorage) {
    // closure : <none>@26085
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionStorage@14947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26086
    }
    // __constructor__@3837
    __constructor__(this, "production-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionStorage@14947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$ProductionStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

