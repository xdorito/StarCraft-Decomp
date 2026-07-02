// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLootDetails extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLootDetails;

  static function __constructor__(_: domkit.CompLootDetails) {
    // closure : <none>@24497
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LootDetails@16237(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24498
    }
    // __constructor__@3837
    __constructor__(this, "loot-details", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LootDetails@16237(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$LootDetails;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

