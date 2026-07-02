// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerInventoryStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerInventoryStorage;

  static function __constructor__(_: domkit.CompPlayerInventoryStorage) {
    // closure : <none>@25941
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorage@17655(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25942
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorage@17655(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.menu.$PlayerInventoryStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

