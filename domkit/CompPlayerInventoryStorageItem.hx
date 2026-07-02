// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerInventoryStorageItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerInventoryStorageItem;

  static function __constructor__(_: domkit.CompPlayerInventoryStorageItem) {
    // closure : <none>@25943
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorageItem@17673(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25944
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-storage-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorageItem@17673(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.menu.$PlayerInventoryStorageItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

