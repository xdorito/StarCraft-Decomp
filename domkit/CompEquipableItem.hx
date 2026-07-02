// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEquipableItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEquipableItem;

  static function __constructor__(_: domkit.CompEquipableItem) {
    // closure : <none>@23076
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipableItem@14921(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23077
    }
    // __constructor__@3837
    __constructor__(this, "equipable-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipableItem@14921(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.menu.$EquipableItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

