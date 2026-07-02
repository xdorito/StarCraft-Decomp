// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerInventoryItemView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerInventoryItemView;

  static function __constructor__(_: domkit.CompPlayerInventoryItemView) {
    // closure : <none>@25931
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryItemView@17654(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25932
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryItemView@17654(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerInventoryItemView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

